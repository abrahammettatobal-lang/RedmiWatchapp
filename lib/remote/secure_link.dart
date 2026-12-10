// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Encrypted, mutually authenticated link between the phone (hub) and a PC
// (control panel).
//
// Pairing: the phone shows a one-time code of 12 characters (60 bits). Both
// sides make a fresh P-256 key pair, exchange public keys and derive the
// session keys from the ECDH secret salted with the code. Each side then
// proves it knows the code with an HMAC over the whole handshake, so a
// man in the middle cannot finish the handshake and cannot try codes offline
// fast enough: the code only lives for 5 minutes and allows 5 wrong tries.
// After pairing, the phone gives the PC a random 256-bit token; later
// connections use that token instead of the code, with fresh ECDH keys every
// time (forward secrecy).
//
// Every message after the handshake is AES-256-GCM with a per-direction key
// and a strictly increasing counter as nonce, so messages cannot be read,
// changed, replayed or reordered.

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as c;
import 'package:pointycastle/export.dart';

/// A channel that carries whole binary messages (a WebSocket, or memory in tests).
abstract class FrameChannel {
  Stream<Uint8List> get frames;
  void send(Uint8List data);
  Future<void> close();
}

/// Two connected in-memory channels, for tests.
(FrameChannel, FrameChannel) memoryChannelPair() {
  final a = StreamController<Uint8List>();
  final b = StreamController<Uint8List>();
  return (_MemoryChannel(a.stream, b), _MemoryChannel(b.stream, a));
}

class _MemoryChannel implements FrameChannel {
  _MemoryChannel(this.frames, this._out);
  @override
  final Stream<Uint8List> frames;
  final StreamController<Uint8List> _out;
  @override
  void send(Uint8List data) {
    if (!_out.isClosed) _out.add(Uint8List.fromList(data));
  }

  @override
  Future<void> close() async => _out.close();
}

class LinkException implements Exception {
  const LinkException(this.message, {this.badSecret = false});
  final String message;
  final bool badSecret;
  @override
  String toString() => message;
}

/// What the client proves it knows.
sealed class LinkSecret {
  const LinkSecret();
}

class PairingCodeSecret extends LinkSecret {
  const PairingCodeSecret(this.code);
  final String code;
}

class TokenSecret extends LinkSecret {
  const TokenSecret(this.token);
  final Uint8List token;
}

/// Pairing codes: Crockford base32 without look-alike letters.
class PairingCode {
  static const alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';

  static String generate([Random? rng]) {
    final r = rng ?? Random.secure();
    final s = List.generate(12, (_) => alphabet[r.nextInt(alphabet.length)]).join();
    return '${s.substring(0, 4)}-${s.substring(4, 8)}-${s.substring(8)}';
  }

  /// Uppercases, drops dashes and spaces, and maps O→0 and I/L→1.
  static String normalize(String input) =>
      input.toUpperCase().replaceAll(RegExp(r'[\s\-]'), '').replaceAll('O', '0').replaceAll(RegExp('[IL]'), '1');

  static bool looksValid(String input) {
    final n = normalize(input);
    return n.length == 12 && n.split('').every(alphabet.contains);
  }
}

/// A finished handshake: send and receive plain messages.
class SecureLink {
  SecureLink._(
    this._ch,
    this._sendKey,
    this._recvKey,
    this._dirOut,
    this.peerId,
    this.peerName,
    Stream<Uint8List> rest, {
    Completer<Map<String, Object?>>? welcome,
  }) {
    _welcome = welcome;
    _sub = rest.listen(_onFrame, onError: (Object e) => _fail(e), onDone: () => _fail(null), cancelOnError: true);
  }

  final FrameChannel _ch;
  final Uint8List _sendKey;
  final Uint8List _recvKey;
  final int _dirOut;
  final String peerId;
  final String peerName;

  /// For a client that just paired: the token to keep for next time.
  Uint8List? newToken;

  late final StreamSubscription<Uint8List> _sub;
  // Single-subscription: buffers messages until the RPC layer listens.
  final _messages = StreamController<Uint8List>();
  Completer<Map<String, Object?>>? _welcome;
  int _sendCounter = 0;
  int _recvCounter = 0;
  bool _closed = false;

  Stream<Uint8List> get messages => _messages.stream;
  bool get isClosed => _closed;

  void send(Uint8List plain) {
    if (_closed) throw const LinkException('La conexión está cerrada.');
    final counter = _sendCounter++;
    final head = Uint8List(8);
    ByteData.sublistView(head).setUint64(0, counter);
    final ct = _gcm(true, _sendKey, counter, _dirOut, plain);
    _ch.send(Uint8List.fromList([...head, ...ct]));
  }

  void sendJson(Object json) => send(Uint8List.fromList(utf8.encode(jsonEncode(json))));

  void _onFrame(Uint8List f) {
    if (f.length < 8 + 16) return _fail(const LinkException('Mensaje dañado.'));
    final counter = ByteData.sublistView(f, 0, 8).getUint64(0);
    if (counter != _recvCounter) return _fail(const LinkException('Mensaje repetido o fuera de orden.'));
    _recvCounter++;
    try {
      final plain = _gcm(false, _recvKey, counter, 1 - _dirOut, Uint8List.sublistView(f, 8));
      final w = _welcome;
      if (w != null && !w.isCompleted) {
        final j = jsonDecode(utf8.decode(plain));
        w.complete(j is Map ? j.cast<String, Object?>() : const {});
        return;
      }
      if (!_messages.isClosed) _messages.add(plain);
    } catch (_) {
      _fail(const LinkException('Mensaje alterado.'));
    }
  }

  void _fail(Object? e) {
    if (_closed) return;
    _closed = true;
    final w = _welcome;
    if (w != null && !w.isCompleted) w.completeError(e ?? const LinkException('La otra parte cerró la conexión.'));
    if (e != null && !_messages.isClosed) _messages.addError(e);
    _messages.close();
    unawaited(_sub.cancel());
    unawaited(_ch.close());
  }

  Future<void> close() async => _fail(null);

  static Uint8List _gcm(bool encrypt, Uint8List key, int counter, int dir, Uint8List data) {
    final nonce = Uint8List(12);
    ByteData.sublistView(nonce).setUint64(4, counter);
    final cipher = GCMBlockCipher(AESEngine())
      ..init(encrypt, AEADParameters(KeyParameter(key), 128, nonce, Uint8List.fromList([dir])));
    return cipher.process(data);
  }
}

// ---------------------------------------------------------------- crypto helpers

final _domain = ECDomainParameters('secp256r1');

SecureRandom _secureRandom() {
  final r = Random.secure();
  return FortunaRandom()..seed(KeyParameter(Uint8List.fromList(List.generate(32, (_) => r.nextInt(256)))));
}

AsymmetricKeyPair<ECPublicKey, ECPrivateKey> _keyPair() {
  final g = ECKeyGenerator()..init(ParametersWithRandom(ECKeyGeneratorParameters(_domain), _secureRandom()));
  final p = g.generateKeyPair();
  return AsymmetricKeyPair(p.publicKey, p.privateKey);
}

Uint8List _encodePub(ECPublicKey k) => k.Q!.getEncoded(false);

Uint8List _shared(ECPrivateKey mine, Uint8List theirs) {
  final point = _domain.curve.decodePoint(theirs);
  if (point == null || point.isInfinity) throw const LinkException('Clave pública no válida.');
  final agreement = ECDHBasicAgreement()..init(mine);
  final x = agreement.calculateAgreement(ECPublicKey(point, _domain));
  final hex = x.toRadixString(16).padLeft(64, '0');
  return Uint8List.fromList([for (var i = 0; i < 32; i++) int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16)]);
}

Uint8List _hmac(List<int> key, List<int> data) => Uint8List.fromList(c.Hmac(c.sha256, key).convert(data).bytes);

Uint8List _hkdf(List<int> salt, List<int> ikm, List<int> info, int length) {
  final prk = _hmac(salt, ikm);
  final out = <int>[];
  var t = <int>[];
  for (var i = 1; out.length < length; i++) {
    t = _hmac(prk, [...t, ...info, i]);
    out.addAll(t);
  }
  return Uint8List.fromList(out.sublist(0, length));
}

Uint8List _salt(LinkSecret s) => switch (s) {
  PairingCodeSecret(:final code) => Uint8List.fromList(
    c.sha256.convert(utf8.encode('metta-pair:${PairingCode.normalize(code)}')).bytes,
  ),
  TokenSecret(:final token) => token,
};

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var d = 0;
  for (var i = 0; i < a.length; i++) {
    d |= a[i] ^ b[i];
  }
  return d == 0;
}

Uint8List randomBytes(int n) {
  final r = Random.secure();
  return Uint8List.fromList(List.generate(n, (_) => r.nextInt(256)));
}

class _Keys {
  _Keys(this.c2s, this.s2c, this.confirm);
  final Uint8List c2s, s2c, confirm;
}

_Keys _derive(Uint8List shared, LinkSecret secret, List<int> transcript) {
  final okm = _hkdf(_salt(secret), shared, [...utf8.encode('metta-link-v1'), ...transcript], 96);
  return _Keys(okm.sublist(0, 32), okm.sublist(32, 64), okm.sublist(64, 96));
}

/// Reads frames one at a time during the handshake, then hands the rest on.
class _Reader {
  _Reader(Stream<Uint8List> frames) {
    _sub = frames.listen(
      (f) => _queue.isEmpty ? _buffer.add(f) : _queue.removeAt(0).complete(f),
      onError: (Object e) {
        for (final q in _queue) {
          q.completeError(e);
        }
        _queue.clear();
      },
      onDone: () {
        _done = true;
        for (final q in _queue) {
          q.completeError(const LinkException('La otra parte cerró la conexión.'));
        }
        _queue.clear();
      },
    );
  }

  late final StreamSubscription<Uint8List> _sub;
  final _buffer = <Uint8List>[];
  final _queue = <Completer<Uint8List>>[];
  bool _done = false;

  Future<Uint8List> next() {
    if (_buffer.isNotEmpty) return Future.value(_buffer.removeAt(0));
    if (_done) return Future.error(const LinkException('La otra parte cerró la conexión.'));
    final c = Completer<Uint8List>();
    _queue.add(c);
    return c.future.timeout(const Duration(seconds: 20), onTimeout: () => throw const LinkException('Tiempo agotado.'));
  }

  /// The remaining frames, buffered ones first.
  Stream<Uint8List> rest() {
    final ctrl = StreamController<Uint8List>();
    for (final b in _buffer) {
      ctrl.add(b);
    }
    _buffer.clear();
    _sub.onData(ctrl.add);
    _sub.onError(ctrl.addError);
    _sub.onDone(ctrl.close);
    if (_done) ctrl.close();
    ctrl.onCancel = _sub.cancel;
    return ctrl.stream;
  }
}

Map<String, Object?> _decode(Uint8List f) {
  final j = jsonDecode(utf8.decode(f));
  if (j is! Map) throw const LinkException('Respuesta no válida.');
  return j.cast<String, Object?>();
}

Uint8List _encode(Map<String, Object?> j) => Uint8List.fromList(utf8.encode(jsonEncode(j)));

// ---------------------------------------------------------------- client (PC)

/// Runs the PC side of the handshake.
Future<SecureLink> clientHandshake(
  FrameChannel ch, {
  required String clientId,
  required String clientName,
  required LinkSecret secret,
}) async {
  final reader = _Reader(ch.frames);
  try {
    final kp = _keyPair();
    final c1 = _encode({
      'v': 1,
      'mode': secret is PairingCodeSecret ? 'pair' : 'resume',
      'id': clientId,
      'name': clientName,
      'pub': base64Encode(_encodePub(kp.publicKey)),
      'n': base64Encode(randomBytes(16)),
    });
    ch.send(c1);
    final s1 = await reader.next();
    final s1j = _decode(s1);
    if (s1j['error'] != null) throw LinkException(_errorText(s1j['error']), badSecret: s1j['error'] == 'bad_secret');
    final shared = _shared(kp.privateKey, base64Decode(s1j['pub']! as String));
    final transcript = c.sha256.convert([...c1, ...s1]).bytes;
    final keys = _derive(shared, secret, transcript);
    ch.send(
      _encode({
        'mac': base64Encode(_hmac(keys.confirm, [0x43, ...transcript])),
      }),
    );
    final s2j = _decode(await reader.next());
    if (s2j['error'] != null) throw LinkException(_errorText(s2j['error']), badSecret: s2j['error'] == 'bad_secret');
    final mac = base64Decode((s2j['mac'] as String?) ?? '');
    if (!_sameBytes(mac, _hmac(keys.confirm, [0x53, ...transcript]))) {
      throw const LinkException('El teléfono no pudo demostrar quién es.', badSecret: true);
    }
    final welcome = Completer<Map<String, Object?>>();
    final link = SecureLink._(
      ch,
      keys.c2s,
      keys.s2c,
      0,
      s1j['id']?.toString() ?? '',
      s1j['name']?.toString() ?? 'Teléfono',
      reader.rest(),
      welcome: welcome,
    );
    final w = await welcome.future.timeout(const Duration(seconds: 20));
    if (w['token'] is String) link.newToken = base64Decode(w['token']! as String);
    return link;
  } catch (e) {
    await ch.close();
    rethrow;
  }
}

String _errorText(Object? code) => switch (code) {
  'bad_secret' => 'El código no es correcto o esta PC ya no está emparejada.',
  'no_pairing' => 'El teléfono no está esperando una PC. Toca "Emparejar una PC" en el teléfono.',
  'locked' => 'Demasiados intentos. Pide un código nuevo en el teléfono.',
  'unknown_client' => 'Esta PC ya no está emparejada con el teléfono.',
  _ => 'El teléfono rechazó la conexión ($code).',
};

// ---------------------------------------------------------------- server (phone)

/// The phone's side of what it knows about PCs.
abstract class LinkAuthority {
  /// The active pairing code, if the user opened the pairing screen.
  String? get pairingCode;

  /// Counts a failed try; returns true when the code is now locked.
  bool pairingFailed();

  /// Saved token for a paired PC.
  Future<Uint8List?> tokenFor(String clientId);

  /// Called after a successful pairing, with the new token to keep.
  Future<void> paired(String clientId, String clientName, Uint8List token);
}

Future<SecureLink> serverHandshake(
  FrameChannel ch, {
  required String serverId,
  required String serverName,
  required LinkAuthority authority,
}) async {
  final reader = _Reader(ch.frames);
  Future<Never> refuse(String code) async {
    ch.send(_encode({'error': code}));
    await ch.close();
    throw LinkException(_errorText(code), badSecret: code == 'bad_secret');
  }

  try {
    final c1 = await reader.next();
    final c1j = _decode(c1);
    final mode = c1j['mode'];
    final clientId = c1j['id']?.toString() ?? '';
    final clientName = _clip(c1j['name']?.toString() ?? 'PC');
    if (clientId.isEmpty || clientId.length > 64) return await refuse('bad_request');
    final LinkSecret secret;
    if (mode == 'pair') {
      final code = authority.pairingCode;
      if (code == null) return await refuse('no_pairing');
      secret = PairingCodeSecret(code);
    } else {
      final token = await authority.tokenFor(clientId);
      if (token == null) return await refuse('unknown_client');
      secret = TokenSecret(token);
    }
    final kp = _keyPair();
    final s1 = _encode({
      'v': 1,
      'id': serverId,
      'name': serverName,
      'pub': base64Encode(_encodePub(kp.publicKey)),
      'n': base64Encode(randomBytes(16)),
    });
    ch.send(s1);
    final shared = _shared(kp.privateKey, base64Decode(c1j['pub']! as String));
    final transcript = c.sha256.convert([...c1, ...s1]).bytes;
    final keys = _derive(shared, secret, transcript);
    final c2j = _decode(await reader.next());
    final mac = base64Decode((c2j['mac'] as String?) ?? '');
    if (!_sameBytes(mac, _hmac(keys.confirm, [0x43, ...transcript]))) {
      if (mode == 'pair' && authority.pairingFailed()) return await refuse('locked');
      return await refuse('bad_secret');
    }
    ch.send(
      _encode({
        'mac': base64Encode(_hmac(keys.confirm, [0x53, ...transcript])),
      }),
    );
    final link = SecureLink._(ch, keys.s2c, keys.c2s, 1, clientId, clientName, reader.rest());
    if (mode == 'pair') {
      final token = randomBytes(32);
      await authority.paired(clientId, clientName, token);
      link.sendJson({'t': 'welcome', 'token': base64Encode(token)});
    } else {
      link.sendJson({'t': 'welcome'});
    }
    return link;
  } catch (e) {
    await ch.close();
    rethrow;
  }
}

String _clip(String s) => s.length <= 40 ? s : s.substring(0, 40);
