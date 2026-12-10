// SPDX-License-Identifier: AGPL-3.0-or-later
import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/remote/secure_link.dart';

class _Authority implements LinkAuthority {
  _Authority(this.pairingCode);
  @override
  String? pairingCode;
  int failures = 0;
  final tokens = <String, Uint8List>{};
  @override
  bool pairingFailed() {
    failures++;
    if (failures >= 5) {
      pairingCode = null;
      return true;
    }
    return false;
  }

  @override
  Future<Uint8List?> tokenFor(String clientId) async => tokens[clientId];

  @override
  Future<void> paired(String clientId, String clientName, Uint8List token) async {
    tokens[clientId] = token;
    pairingCode = null;
  }
}

/// A channel in the middle that can see and change frames.
(FrameChannel, FrameChannel) _tappedPair(Uint8List Function(Uint8List)? tamperToServer) {
  final (a, b) = memoryChannelPair();
  if (tamperToServer == null) return (a, b);
  final toServer = StreamController<Uint8List>();
  b.frames.listen((f) => toServer.add(tamperToServer(f)), onDone: toServer.close);
  return (a, _Wrapped(toServer.stream, b));
}

class _Wrapped implements FrameChannel {
  _Wrapped(this.frames, this.inner);
  @override
  final Stream<Uint8List> frames;
  final FrameChannel inner;
  @override
  void send(Uint8List data) => inner.send(data);
  @override
  Future<void> close() => inner.close();
}

Future<(SecureLink, SecureLink)> _connect(_Authority auth, LinkSecret secret, {String id = 'pc-1'}) async {
  final (pc, phone) = memoryChannelPair();
  final server = serverHandshake(phone, serverId: 'phone-1', serverName: 'Redmi', authority: auth);
  final client = clientHandshake(pc, clientId: id, clientName: 'Escritorio', secret: secret);
  return (await client, await server);
}

void main() {
  test('pairing codes are 12 characters and normalize look-alike letters', () {
    final code = PairingCode.generate();
    expect(code, matches(RegExp(r'^[0-9A-Z]{4}-[0-9A-Z]{4}-[0-9A-Z]{4}$')));
    expect(PairingCode.looksValid(code.toLowerCase()), isTrue);
    expect(PairingCode.normalize('o1l-i'), '0111');
  });

  test('pairs with the code, gets a token and exchanges encrypted messages', () async {
    final auth = _Authority('ABCD-EFGH-JKMN');
    final (pc, phone) = await _connect(auth, const PairingCodeSecret('abcd efgh jkmn'));
    expect(pc.newToken, hasLength(32));
    expect(auth.tokens['pc-1'], pc.newToken);
    expect(pc.peerName, 'Redmi');
    expect(phone.peerName, 'Escritorio');

    final got = phone.messages.first;
    pc.sendJson({'hola': 'reloj'});
    expect(jsonDecode(utf8.decode(await got)), {'hola': 'reloj'});
    final back = pc.messages.first;
    phone.sendJson({'ok': true});
    expect(jsonDecode(utf8.decode(await back)), {'ok': true});
  });

  test('later connections use the token, not the code', () async {
    final auth = _Authority('ABCD-EFGH-JKMN');
    final (pc, _) = await _connect(auth, const PairingCodeSecret('ABCD-EFGH-JKMN'));
    expect(auth.pairingCode, isNull);
    final (pc2, phone2) = await _connect(auth, TokenSecret(pc.newToken!));
    expect(pc2.newToken, isNull);
    final got = phone2.messages.first;
    pc2.sendJson({'n': 1});
    expect(jsonDecode(utf8.decode(await got)), {'n': 1});
  });

  test('a wrong code fails on both sides, and five tries lock the code', () async {
    final auth = _Authority('ABCD-EFGH-JKMN');
    for (var i = 0; i < 5; i++) {
      final (pc, phone) = memoryChannelPair();
      final server = serverHandshake(phone, serverId: 'p', serverName: 'R', authority: auth);
      final client = clientHandshake(
        pc,
        clientId: 'x',
        clientName: 'X',
        secret: const PairingCodeSecret('ZZZZ-ZZZZ-ZZZZ'),
      );
      await expectLater(client, throwsA(isA<LinkException>()));
      await expectLater(server, throwsA(isA<LinkException>()));
    }
    expect(auth.pairingCode, isNull);
    final (pc, phone) = memoryChannelPair();
    unawaited(serverHandshake(phone, serverId: 'p', serverName: 'R', authority: auth).then((_) {}, onError: (_) {}));
    await expectLater(
      clientHandshake(pc, clientId: 'x', clientName: 'X', secret: const PairingCodeSecret('ABCD-EFGH-JKMN')),
      throwsA(isA<LinkException>().having((e) => e.message, 'message', contains('Emparejar'))),
    );
  });

  test('an unknown PC with a made-up token is refused', () async {
    final auth = _Authority(null);
    final (pc, phone) = memoryChannelPair();
    unawaited(serverHandshake(phone, serverId: 'p', serverName: 'R', authority: auth).then((_) {}, onError: (_) {}));
    await expectLater(
      clientHandshake(pc, clientId: 'x', clientName: 'X', secret: TokenSecret(randomBytes(32))),
      throwsA(isA<LinkException>()),
    );
  });

  test('a changed message closes the link', () async {
    final auth = _Authority('ABCD-EFGH-JKMN');
    var count = 0;
    final (pcCh, phoneCh) = _tappedPair((f) {
      count++;
      // Frames 1-2 are the handshake; flip a bit in the first encrypted message.
      if (count == 3) f[f.length - 1] ^= 1;
      return f;
    });
    final server = serverHandshake(phoneCh, serverId: 'p', serverName: 'R', authority: auth);
    final pc = await clientHandshake(
      pcCh,
      clientId: 'x',
      clientName: 'X',
      secret: const PairingCodeSecret('ABCD-EFGH-JKMN'),
    );
    final phone = await server;
    final errors = <Object>[];
    final done = Completer<void>();
    phone.messages.listen((_) {}, onError: errors.add, onDone: done.complete);
    pc.sendJson({'evil': false});
    await done.future.timeout(const Duration(seconds: 5));
    expect(errors.single.toString(), contains('alterado'));
    expect(phone.isClosed, isTrue);
  });
}
