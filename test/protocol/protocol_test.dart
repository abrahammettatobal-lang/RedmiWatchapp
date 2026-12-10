// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/core/protocol/crypto.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_system.pb.dart';
import 'package:metta_watch/core/protocol/session_keys.dart';
import 'package:metta_watch/core/protocol/spp_packets.dart';
import 'package:metta_watch/core/protocol/xiaomi_link.dart';
import 'package:metta_watch/core/transport/loopback_transport.dart';

import '../support/fake_watch.dart';
import 'crypto_vectors.dart';

Uint8List hx(String s) =>
    Uint8List.fromList([for (var i = 0; i < s.length; i += 2) int.parse(s.substring(i, i + 2), radix: 16)]);
String toHex(List<int> b) => b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

void main() {
  group('crypto vs Python reference', () {
    final keys = SessionKeys.derive(hx(vSecret), hx(vPhoneNonce), hx(vWatchNonce));

    test('step 3 key derivation', () {
      expect(toHex(computeAuthStep3Hmac(hx(vSecret), hx(vPhoneNonce), hx(vWatchNonce))), vStep3);
    });
    test('handshake hmacs', () {
      expect(toHex(keys.expectedWatchHmac(hx(vPhoneNonce), hx(vWatchNonce))), vWatchHmac);
      expect(toHex(keys.appConfirmHmac(hx(vPhoneNonce), hx(vWatchNonce))), vAppHmac);
    });
    test('AES-CCM encrypt with counter', () {
      expect(toHex(keys.encrypt(hx(vPlain), 7)), vCcmCounter7);
    });
    test('AES-CCM decrypt what the watch sends, with and without MAC check', () {
      expect(toHex(keys.decrypt(hx(vCcmFromWatch))), vPlain);
      keys.checkDecryptionMac = false;
      expect(toHex(keys.decrypt(hx(vCcmFromWatch))), vPlain);
      keys.checkDecryptionMac = true;
    });
    test('AES-CCM rejects a tampered MAC', () {
      final bad = hx(vCcmFromWatch)..[0] ^= 1;
      expect(() => keys.decrypt(bad), throwsA(anything));
    });
    test('AES-CTR (V2) round trip', () {
      expect(toHex(keys.encryptV2(hx(vPlain))), vCtrV2);
    });
    test('CRC16/ARC', () {
      expect(crc16Arc('123456789'.codeUnits), vCrcCheck);
      expect(crc16Arc(hx(vPlain)), vCrcPlain);
    });
  });

  group('SPP V2 frames (Gadgetbridge test vectors)', () {
    test('empty ack frame', () {
      final p = SppV2Packet.decode(Uint8List.fromList([0xa5, 0xa5, 1, 0xf2, 0, 0, 0, 0]));
      expect(p, isA<SppV2Ack>());
      expect(p!.seq, 0xf2);
    });
    test('captured nack', () {
      final p = SppV2Packet.decode(Uint8List.fromList([0xa5, 0xa5, 0x00, 0xf6, 0, 0, 0, 0]));
      expect(p, isA<SppV2Nack>());
      expect(p!.seq, 0xf6);
    });
    test('truncated header', () {
      expect(SppV2Packet.decode(Uint8List.fromList([0xa5, 0xa5, 1])), isNull);
    });
    test('declared payload missing', () {
      expect(SppV2Packet.decode(Uint8List.fromList([0xa5, 0xa5, 3, 1, 6, 0, 0, 0])), isNull);
    });
    test('checksum mismatch', () {
      expect(SppV2Packet.decode(Uint8List.fromList([0xa5, 0xa5, 3, 1, 2, 0, 0xff, 0xff, 1, 1])), isNull);
    });
    test('data frame round trip', () {
      final f = SppV2.encodeFrame(SppV2.typeData, 9, Uint8List.fromList([1, 1, 0xaa, 0xbb]));
      final p = SppV2Packet.decode(f) as SppV2Data;
      expect(p.seq, 9);
      expect(p.channel, Channel.protobufCommand);
      expect(p.body, [0xaa, 0xbb]);
    });
  });

  group('send window (Gadgetbridge tests)', () {
    void send(SppV2SendWindow w, int n) {
      for (var i = 0; i < n; i++) {
        final s = w.nextSequenceNumber();
        w.onSent(s, Uint8List.fromList([s]));
      }
    }

    test('ack is cumulative', () {
      final w = SppV2SendWindow();
      send(w, 5);
      expect(w.onAck(2), 3);
      expect(w.oldestUnacked, 3);
      expect(w.unackedFrames.length, 2);
    });
    test('ignores an ack for no unacked frame', () {
      final w = SppV2SendWindow();
      send(w, 5);
      w.onAck(2);
      expect(w.onAck(1), 0);
      expect(w.onAck(9), 0);
      expect(w.oldestUnacked, 3);
    });
    test('sequence numbers wrap', () {
      final w = SppV2SendWindow();
      send(w, 254);
      w.onAck(253);
      send(w, 4);
      expect(w.oldestUnacked, 254);
      expect(w.onAck(0), 3);
      expect(w.oldestUnacked, 1);
      expect(w.nextSequenceNumber(), 2);
    });
    test('forgets the oldest frames past the limit', () {
      final w = SppV2SendWindow();
      send(w, SppV2SendWindow.maxTracked + 2);
      expect(w.oldestUnacked, 2);
      expect(w.unackedFrames.length, SppV2SendWindow.maxTracked);
    });
    test('clear restarts the sequence', () {
      final w = SppV2SendWindow();
      send(w, 3);
      w.clear();
      expect(w.isEmpty, isTrue);
      expect(w.oldestUnacked, -1);
      expect(w.nextSequenceNumber(), 0);
    });
  });

  group('SPP V1 frames', () {
    test('version request matches Gadgetbridge layout', () {
      final f = SppV1.encodeFrame(
        channel: Channel.version,
        opCode: SppV1.opRead,
        frameSerial: 0,
        dataType: SppV1.dataPlain,
        payload: Uint8List(0),
        needsResponse: true,
      );
      expect(toHex(f), 'badcfe00c00300000000ef');
    });
    test('round trip and partial buffers', () {
      final f = SppV1.encodeFrame(
        channel: Channel.protobufCommand,
        opCode: 2,
        frameSerial: 5,
        dataType: 1,
        payload: Uint8List.fromList([1, 2, 3]),
      );
      expect(sppV1Check(Uint8List.sublistView(f, 0, 6)).status, ParseStatus.incomplete);
      final r = sppV1Check(f);
      expect(r.status, ParseStatus.complete);
      expect(r.size, f.length);
      final d = SppV1Frame.decode(f)!;
      expect(d.rawChannel, SppV1.chProtoTx);
      expect(d.frameSerial, 5);
      expect(d.payload, [1, 2, 3]);
    });
  });

  group('handshake against a fake watch', () {
    final secret = hx(vSecret);

    Future<(XiaomiLink, FakeWatch, LoopbackTransport)> connect(
      int version, {
      bool wrongKey = false,
      int maxWrite = 64,
    }) async {
      final t = LoopbackTransport(maxWriteSize: maxWrite);
      final w = FakeWatch(t, secret, protocolVersion: version, wrongKey: wrongKey);
      final link = XiaomiLink(
        t,
        secret,
        identity: const PhoneIdentity(model: 'Pixel 8', apiLevel: 34, region: 'mx'),
        resendTimeout: const Duration(milliseconds: 50),
      );
      return (link, w, t);
    }

    for (final version in [1, 2]) {
      test('authenticates and exchanges encrypted commands (protocol $version)', () async {
        final (link, watch, _) = await connect(version);
        await link.open().timeout(const Duration(seconds: 2));
        expect(link.state, LinkState.ready);
        expect(link.isV2, version >= 2);
        expect(watch.authenticated, isTrue);
        expect(watch.companionDevice!.phoneName, 'Pixel 8');
        expect(watch.companionDevice!.region, 'MX');
        expect(watch.companionDevice!.unknown3, 224);

        watch.onCommand = (c) => [
          Command(
            type: CommandType.system,
            subtype: 1,
            system: System(power: Power(battery: Battery(level: 77))),
          ),
        ];
        final reply = await link.request(
          Command(type: CommandType.system, subtype: 1),
          timeout: const Duration(seconds: 2),
        );
        expect(reply.system.power.battery.level, 77);
        expect(watch.received.single.type, CommandType.system);
        if (version == 1) expect(watch.lastAppCounter, 1);

        // second command uses the next counter
        await link.request(Command(type: CommandType.system, subtype: 1));
        if (version == 1) expect(watch.lastAppCounter, 2);

        link.sendData(Uint8List.fromList([9, 8, 7]));
        await link.flush();
        await Future<void>.delayed(Duration.zero);
        expect(watch.receivedData.single, [9, 8, 7]);

        final chunk = link.activityChunks.first;
        watch.sendActivity(Uint8List.fromList([1, 2, 3, 4]));
        expect(await chunk.timeout(const Duration(seconds: 1)), [1, 2, 3, 4]);
        await link.dispose();
      });
    }

    test('wrong key is reported in Spanish and the link fails', () async {
      final (link, _, _) = await connect(1, wrongKey: true);
      await expectLater(link.open().timeout(const Duration(seconds: 2)), throwsA(isA<AuthFailed>()));
      expect(link.state, LinkState.failed);
      await link.dispose();
    });

    test('V2 resends a frame the watch never acked', () async {
      final (link, watch, _) = await connect(2);
      await link.open();
      final before = watch.dataFramesSeen;
      watch.dropNextDataFrame = true;
      final got = watch.commands.first.timeout(const Duration(seconds: 2));
      link.sendCommand(Command(type: CommandType.system, subtype: 3));
      final c = await got;
      expect(c.subtype, 3);
      expect(watch.dataFramesSeen, before + 2);
      await link.dispose();
    });

    test('garbage between frames is skipped', () async {
      final (link, watch, t) = await connect(1);
      await link.open();
      final got = link.commands.first;
      t.feed(Uint8List.fromList([0x00, 0x11, 0xba, 0x22]));
      watch.sendCommand(Command(type: CommandType.system, subtype: 9));
      expect((await got.timeout(const Duration(seconds: 1))).subtype, 9);
      await link.dispose();
    });
  });
}
