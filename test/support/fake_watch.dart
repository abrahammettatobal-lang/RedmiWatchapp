// SPDX-License-Identifier: AGPL-3.0-or-later
// A scripted stand-in for the Redmi Watch 6, used to test the protocol layer.

import 'dart:async';
import 'dart:typed_data';

import 'package:metta_watch/core/protocol/crypto.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi.pb.dart';
import 'package:metta_watch/core/protocol/gen/xiaomi/wear_account.pb.dart';
import 'package:metta_watch/core/protocol/spp_packets.dart';
import 'package:metta_watch/core/protocol/xiaomi_link.dart';
import 'package:metta_watch/core/transport/loopback_transport.dart';

class FakeWatch {
  FakeWatch(this.transport, this.secret, {this.protocolVersion = 1, Uint8List? watchNonce, this.wrongKey = false})
    : watchNonce = watchNonce ?? Uint8List.fromList(List.generate(16, (i) => 0xf0 + i)) {
    transport.onWrite = _onBytes;
  }

  final LoopbackTransport transport;
  final Uint8List secret;
  final int protocolVersion;
  final Uint8List watchNonce;
  final bool wrongKey;

  /// Commands the app sent after authentication, decrypted.
  final received = <Command>[];
  final receivedData = <Uint8List>[];
  final _cmd = StreamController<Command>.broadcast();
  Stream<Command> get commands => _cmd.stream;
  Command? companionInfoCommand;
  CompanionDevice? companionDevice;
  bool authenticated = false;
  int lastAppCounter = 0;
  bool dropNextDataFrame = false;
  int dataFramesSeen = 0;

  /// Called for each decrypted command; return replies to send back.
  List<Command> Function(Command)? onCommand;

  Uint8List _buf = Uint8List(0);
  Uint8List? _phoneNonce;
  Uint8List? _decKey, _encKey, _decNonce, _encNonce; // app-side naming
  int _v2Seq = 0;

  bool get _v2 => protocolVersion >= 2;

  void _onBytes(Uint8List data) {
    _buf = Uint8List.fromList([..._buf, ...data]);
    while (true) {
      final r = _v2 && _sessionStarted ? sppV2Check(_buf) : sppV1Check(_buf);
      if (r.status != ParseStatus.complete) {
        if (r.status == ParseStatus.invalid && !_sessionStarted && _v2) {
          // switch to V2 parsing once the app sends its session config
          final r2 = sppV2Check(_buf);
          if (r2.status == ParseStatus.complete) {
            _sessionStarted = true;
            continue;
          }
        }
        return;
      }
      final frame = Uint8List.fromList(_buf.sublist(0, r.size));
      _buf = Uint8List.fromList(_buf.sublist(r.size));
      _sessionStarted && _v2 ? _handleV2(frame) : _handleV1(frame);
    }
  }

  bool _sessionStarted = false;

  void _send(Uint8List bytes) => scheduleMicrotask(() => transport.feed(bytes));

  // ---------------------------------------------------------------- V1

  void _handleV1(Uint8List bytes) {
    final f = SppV1Frame.decode(bytes)!;
    if (f.channel == Channel.version) {
      _send(
        SppV1.encodeFrame(
          channel: Channel.version,
          opCode: SppV1.opSend,
          frameSerial: 0,
          dataType: SppV1.dataPlain,
          payload: Uint8List.fromList([protocolVersion, 0]),
        ),
      );
      return;
    }
    var payload = f.payload;
    if (f.dataType == SppV1.dataEncrypted) {
      if (f.rawChannel == SppV1.chProtoTx) {
        final counter = payload[0] | (payload[1] << 8);
        lastAppCounter = counter;
        payload = aesCcmDecrypt(_encKey!, _nonce(_encNonce!, counter), Uint8List.sublistView(payload, 2));
      } else {
        payload = aesCcmDecrypt(_encKey!, _nonce(_encNonce!, 0), payload);
      }
    }
    if (f.channel == Channel.data) {
      receivedData.add(payload);
      return;
    }
    _handleCommand(Command.fromBuffer(payload));
  }

  // ---------------------------------------------------------------- V2

  void _handleV2(Uint8List bytes) {
    final p = SppV2Packet.decode(bytes)!;
    switch (p) {
      case SppV2SessionConfig():
        _sendV2(SppV2.typeSessionConfig, SppV2.sessionConfigPayload(SppV2.opStartSessionResponse));
      case SppV2Data(:final seq, :final channel, :final body, :final encrypted):
        dataFramesSeen++;
        if (dropNextDataFrame) {
          dropNextDataFrame = false;
          return; // pretend it was lost: no ack
        }
        _sendV2(SppV2.typeAck, Uint8List(0), seq: seq);
        final plain = encrypted ? aesCtrKeyAsIv(_encKey!, body) : body;
        if (channel == Channel.data) {
          receivedData.add(plain);
        } else {
          _handleCommand(Command.fromBuffer(plain));
        }
      case SppV2Ack() || SppV2Nack():
        break;
    }
  }

  void _sendV2(int type, Uint8List payload, {int? seq}) {
    _send(SppV2.encodeFrame(type, seq ?? (_v2Seq++ & 0xff), payload));
  }

  // ---------------------------------------------------------------- commands

  Uint8List _nonce(Uint8List base, int counter) {
    final b = ByteData(12);
    for (var i = 0; i < 4; i++) {
      b.setUint8(i, base[i]);
    }
    b.setUint32(8, counter, Endian.little);
    return b.buffer.asUint8List();
  }

  void _handleCommand(Command c) {
    if (c.type == CommandType.auth && c.subtype == AuthSubtype.nonce) {
      _phoneNonce = Uint8List.fromList(c.auth.appVerify.nonce);
      final m = computeAuthStep3Hmac(wrongKey ? Uint8List(16) : secret, _phoneNonce!, watchNonce);
      _decKey = Uint8List.fromList(m.sublist(0, 16));
      _encKey = Uint8List.fromList(m.sublist(16, 32));
      _decNonce = Uint8List.fromList(m.sublist(32, 36));
      _encNonce = Uint8List.fromList(m.sublist(36, 40));
      final hmac = hmacSha256(_decKey!, concat([watchNonce, _phoneNonce!]));
      sendCommand(
        Command(
          type: CommandType.auth,
          subtype: AuthSubtype.nonce,
          auth: Account(
            deviceVerify: Auth_DeviceVerify(nonce: watchNonce, hmac: hmac),
          ),
        ),
      );
      return;
    }
    if (c.type == CommandType.auth && c.subtype == AuthSubtype.auth) {
      final expected = hmacSha256(_encKey!, concat([_phoneNonce!, watchNonce]));
      final ok = _eq(expected, c.auth.appConfirm.encryptedNonces);
      companionInfoCommand = c;
      companionDevice = CompanionDevice.fromBuffer(
        aesCcmDecrypt(_encKey!, _nonce(_encNonce!, 0), Uint8List.fromList(c.auth.appConfirm.encryptedDeviceInfo)),
      );
      authenticated = ok;
      sendCommand(
        ok
            ? Command(type: CommandType.auth, subtype: AuthSubtype.auth)
            : Command(type: CommandType.auth, subtype: AuthSubtype.sendUserId, auth: Account(status: 0)),
      );
      return;
    }
    received.add(c);
    _cmd.add(c);
    for (final reply in onCommand?.call(c) ?? const <Command>[]) {
      sendCommand(reply);
    }
  }

  static bool _eq(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Sends a command to the app, encrypted once authenticated.
  void sendCommand(Command c) {
    final plain = c.writeToBuffer();
    final isAuth = c.type == CommandType.auth;
    if (_v2) {
      final enc = !isAuth;
      final body = enc ? aesCtrKeyAsIv(_decKey!, plain) : plain;
      _sendV2(SppV2.typeData, Uint8List.fromList([SppV2.chProtobuf, enc ? SppV2.opEncrypted : SppV2.opPlain, ...body]));
      return;
    }
    final enc = !isAuth;
    _send(
      SppV1.encodeFrame(
        channel: Channel.protobufCommand,
        opCode: SppV1.opSend,
        frameSerial: 0,
        dataType: enc ? SppV1.dataEncrypted : SppV1.dataAuth,
        payload: enc ? aesCcmEncrypt(_decKey!, _nonce(_decNonce!, 0), plain) : plain,
      ),
    );
  }

  /// Sends raw bytes on the activity channel.
  void sendActivity(Uint8List bytes) {
    if (_v2) {
      _sendV2(
        SppV2.typeData,
        Uint8List.fromList([SppV2.chActivity, SppV2.opEncrypted, ...aesCtrKeyAsIv(_decKey!, bytes)]),
      );
    } else {
      _send(
        SppV1.encodeFrame(
          channel: Channel.activity,
          opCode: SppV1.opSend,
          frameSerial: 0,
          dataType: SppV1.dataPlain,
          payload: bytes,
        ),
      );
    }
  }
}
