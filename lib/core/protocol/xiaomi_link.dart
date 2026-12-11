// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiSppSupport.java, XiaomiSppProtocolV1/V2.java,
// XiaomiAuthService.java), AGPL-3.0-or-later.

import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import '../log/packet_log.dart';
import '../transport/transport.dart';
import 'gen/xiaomi.pb.dart';
import 'gen/xiaomi/wear_account.pb.dart';
import 'session_keys.dart';
import 'spp_packets.dart';

/// Command type ids, one per watch service.
abstract final class CommandType {
  static const auth = 1;
  static const system = 2;
  static const watchface = 4;
  static const notification = 7;
  static const health = 8;
  static const weather = 10;
  static const calendar = 12;
  static const schedule = 17;
  static const music = 18;
  static const rpk = 20;
  static const phonebook = 21;
  static const dataUpload = 22;
}

abstract final class AuthSubtype {
  static const sendUserId = 5;
  static const nonce = 26;
  static const auth = 27;
}

enum LinkState { idle, waitingVersion, startingSession, authenticating, ready, failed, closed }

class AuthFailed implements Exception {
  final String message;
  const AuthFailed(this.message);
  @override
  String toString() => message;
}

/// Identity sent to the watch during the handshake.
class PhoneIdentity {
  final String model;
  final double apiLevel;
  final String region; // two upper-case letters
  const PhoneIdentity({this.model = 'Zinarix Watch', this.apiLevel = 34, this.region = 'MX'});
}

/// Speaks the Xiaomi SPP protocol (V1 or V2) on top of a [WatchTransport]:
/// framing, version detection, the encrypted handshake and command routing.
class XiaomiLink {
  XiaomiLink(
    this.transport,
    this.secretKey, {
    this.identity = const PhoneIdentity(),
    PacketLog? log,
    Random? random,
    this.versionTimeout = const Duration(seconds: 5),
    this.resendTimeout = const Duration(seconds: 10),
    this.maxTimeoutsWithoutAck = 3,
  }) : log = log ?? PacketLog(),
       _random = random ?? Random.secure();

  final WatchTransport transport;
  final Uint8List secretKey;
  final PhoneIdentity identity;
  final PacketLog log;
  final Random _random;
  final Duration versionTimeout;
  final Duration resendTimeout;
  final int maxTimeoutsWithoutAck;

  final _commands = StreamController<Command>.broadcast();
  final _activity = StreamController<Uint8List>.broadcast();
  final _state = StreamController<LinkState>.broadcast();

  /// Decoded commands from the watch (auth commands excluded).
  Stream<Command> get commands => _commands.stream;

  /// Raw chunks on the activity (fitness file) channel.
  Stream<Uint8List> get activityChunks => _activity.stream;
  Stream<LinkState> get states => _state.stream;

  LinkState _current = LinkState.idle;
  LinkState get state => _current;
  bool _v2 = false;
  bool get isV2 => _v2;

  SessionKeys? _keys;
  bool _encrypted = false;
  Uint8List? _phoneNonce;
  final _rx = BytesBuilder(copy: false);
  Uint8List _buffer = Uint8List(0);
  int _frameCounter = 0;
  int _encryptionCounter = 0;
  final _window = SppV2SendWindow();
  Timer? _versionTimer;
  Timer? _resendTimer;
  int _timeoutsWithoutAck = 0;
  Completer<void>? _ready;
  StreamSubscription<Uint8List>? _sub;
  StreamSubscription<bool>? _linkSub;
  Future<void> _writeQueue = Future.value();

  void _setState(LinkState s) {
    _current = s;
    if (!_state.isClosed) _state.add(s);
  }

  /// Opens the session on an already connected transport and completes once
  /// the watch accepted the key.
  Future<void> open() {
    _reset();
    _ready = Completer<void>();
    _sub = transport.incoming.listen(_onBytes);
    _linkSub = transport.linkUp.listen((up) {
      if (!up) _fail(const AuthFailed('El reloj se desconectó.'), closed: true);
    });
    _setState(LinkState.waitingVersion);
    _write(
      SppV1.encodeFrame(
        channel: Channel.version,
        opCode: SppV1.opRead,
        frameSerial: 0,
        dataType: SppV1.dataPlain,
        payload: Uint8List(0),
        needsResponse: true,
      ),
    );
    _versionTimer = Timer(versionTimeout, () {
      log.info('Sin respuesta de versión, uso el protocolo 1');
      _onVersion(Uint8List(0));
    });
    return _ready!.future;
  }

  Future<void> close() async {
    _cancelTimers();
    await _sub?.cancel();
    await _linkSub?.cancel();
    _sub = null;
    _linkSub = null;
    _setState(LinkState.closed);
  }

  Future<void> dispose() async {
    await close();
    await _commands.close();
    await _activity.close();
    await _state.close();
  }

  void _reset() {
    _cancelTimers();
    _v2 = false;
    _keys = null;
    _encrypted = false;
    _buffer = Uint8List(0);
    _frameCounter = 0;
    _encryptionCounter = 0;
    _window.clear();
    _timeoutsWithoutAck = 0;
  }

  void _cancelTimers() {
    _versionTimer?.cancel();
    _resendTimer?.cancel();
    _versionTimer = null;
    _resendTimer = null;
  }

  void _fail(Object error, {bool closed = false}) {
    _cancelTimers();
    _setState(closed ? LinkState.closed : LinkState.failed);
    final r = _ready;
    if (r != null && !r.isCompleted) r.completeError(error);
  }

  // ----------------------------------------------------------------- sending

  void _write(Uint8List bytes) {
    log.bytes(Direction.toWatch, bytes);
    _writeQueue = _writeQueue
        .then((_) async {
          final max = transport.maxWriteSize;
          for (var o = 0; o < bytes.length; o += max) {
            await transport.write(Uint8List.sublistView(bytes, o, min(o + max, bytes.length)));
          }
        })
        .catchError((Object e) {
          log.error('Error al escribir: $e');
        });
  }

  /// Waits until every queued write reached the transport.
  Future<void> flush() => _writeQueue;

  void sendCommand(Command command) {
    if (command.type != CommandType.auth) log.info('→ comando ${command.type}/${command.subtype}');
    final bytes = command.writeToBuffer();
    final channel = command.type == CommandType.auth ? Channel.authentication : Channel.protobufCommand;
    _writePacket(channel, bytes);
  }

  /// Sends one chunk on the bulk data channel (file uploads).
  void sendData(Uint8List chunk) => _writePacket(Channel.data, chunk);

  /// Sends [command] and waits for the first reply with the same type and
  /// subtype (or the given ones).
  Future<Command> request(
    Command command, {
    int? replyType,
    int? replySubtype,
    Duration timeout = const Duration(seconds: 10),
  }) {
    final type = replyType ?? command.type;
    final subtype = replySubtype ?? command.subtype;
    final f = commands.firstWhere((c) => c.type == type && c.subtype == subtype).timeout(timeout);
    sendCommand(command);
    return f;
  }

  void _writePacket(Channel channel, Uint8List data) {
    if (_v2) {
      final payload = SppV2.dataPayload(channel, data, (b) => _keys!.encryptV2(b));
      final seq = _window.nextSequenceNumber();
      final frame = SppV2.encodeFrame(SppV2.typeData, seq, payload);
      _window.onSent(seq, frame);
      _write(frame);
      _armResend();
      return;
    }
    final dataType = SppV1.dataTypeFor(channel);
    var payload = data;
    if (dataType == SppV1.dataEncrypted) {
      final keys = _keys;
      if (keys == null) throw StateError('Aún no hay llaves de sesión');
      if (channel == Channel.protobufCommand) {
        final counter = ++_encryptionCounter & 0xffff;
        final enc = keys.encrypt(data, counter);
        payload = Uint8List(enc.length + 2)
          ..[0] = counter & 0xff
          ..[1] = (counter >> 8) & 0xff
          ..setRange(2, enc.length + 2, enc);
      } else {
        payload = keys.encrypt(data, 0);
      }
    }
    _write(
      SppV1.encodeFrame(
        channel: channel,
        opCode: SppV1.opSend,
        frameSerial: _frameCounter++ & 0xff,
        dataType: dataType,
        payload: payload,
      ),
    );
  }

  // ----------------------------------------------------------------- V2 window

  void _armResend() {
    _resendTimer ??= Timer(resendTimeout, _onResendTimeout);
  }

  void _onResendTimeout() {
    _resendTimer = null;
    if (_window.isEmpty) {
      _timeoutsWithoutAck = 0;
      return;
    }
    _timeoutsWithoutAck++;
    if (_timeoutsWithoutAck >= maxTimeoutsWithoutAck) {
      log.error('El reloj dejó de confirmar paquetes; cierro la conexión');
      _window.clear();
      _fail(const AuthFailed('El reloj dejó de responder.'));
      transport.disconnect();
      return;
    }
    _resendAll();
  }

  void _resendAll() {
    for (final f in _window.unackedFrames) {
      _write(f);
    }
    _armResend();
  }

  void _onAck(int seq) {
    if (_window.onAck(seq) > 0) {
      _timeoutsWithoutAck = 0;
      _resendTimer?.cancel();
      _resendTimer = null;
      if (!_window.isEmpty) _armResend();
    }
  }

  void _onNack(int expected) {
    _onAck((expected - 1) & 0xff);
    if (_window.oldestUnacked != expected) return;
    _resendAll();
  }

  // ----------------------------------------------------------------- receiving

  void _onBytes(Uint8List chunk) {
    log.bytes(Direction.fromWatch, chunk);
    _rx.add(chunk);
    final more = _rx.takeBytes();
    _buffer = _buffer.isEmpty
        ? Uint8List.fromList(more)
        : (BytesBuilder()
                ..add(_buffer)
                ..add(more))
              .takeBytes();
    _drain();
  }

  void _drain() {
    while (_buffer.isNotEmpty) {
      final r = _v2 ? sppV2Check(_buffer) : sppV1Check(_buffer);
      switch (r.status) {
        case ParseStatus.incomplete:
          return;
        case ParseStatus.invalid:
          final next = nextFrameOffset(_buffer, _v2 ? SppV2.preamble[0] : SppV1.preamble[0]);
          _buffer = next < 0 ? Uint8List(0) : Uint8List.fromList(_buffer.sublist(next));
          continue;
        case ParseStatus.complete:
          final frame = Uint8List.fromList(_buffer.sublist(0, r.size));
          _buffer = Uint8List.fromList(_buffer.sublist(r.size));
          try {
            _v2 ? _handleV2(frame) : _handleV1(frame);
          } catch (e) {
            log.error('Paquete no válido: $e');
          }
      }
    }
  }

  void _handleV1(Uint8List bytes) {
    final f = SppV1Frame.decode(bytes);
    if (f == null) {
      log.error('Trama V1 mal formada');
      return;
    }
    var payload = f.payload;
    if (f.dataType == SppV1.dataEncrypted && _keys != null && _encrypted) {
      payload = _keys!.decrypt(payload);
    }
    _route(f.channel, payload);
  }

  void _handleV2(Uint8List bytes) {
    final p = SppV2Packet.decode(bytes);
    switch (p) {
      case null:
        log.error('Trama V2 mal formada');
      case SppV2SessionConfig():
        _startHandshake();
      case SppV2Data(:final seq, :final channel, :final body, :final encrypted):
        try {
          _route(channel, encrypted ? _keys!.decryptV2(body) : body);
        } finally {
          _write(SppV2.encodeFrame(SppV2.typeAck, seq, Uint8List(0)));
        }
      case SppV2Ack(:final seq):
        _onAck(seq);
      case SppV2Nack(:final seq):
        _onNack(seq);
    }
  }

  void _route(Channel channel, Uint8List payload) {
    switch (channel) {
      case Channel.version:
        _onVersion(payload);
      case Channel.protobufCommand || Channel.authentication:
        final Command cmd;
        try {
          cmd = Command.fromBuffer(payload);
        } catch (e) {
          log.error('No pude leer el comando: $e');
          return;
        }
        if (cmd.type == CommandType.auth) {
          _onAuthCommand(cmd);
        } else if (!_commands.isClosed) {
          log.info('← comando ${cmd.type}/${cmd.subtype}');
          _commands.add(cmd);
        }
      case Channel.activity:
        if (!_activity.isClosed) _activity.add(payload);
      case Channel.data || Channel.unknown:
        log.info('Paquete en canal ${channel.name} sin manejar');
    }
  }

  void _onVersion(Uint8List payload) {
    if (_current != LinkState.waitingVersion) return;
    _versionTimer?.cancel();
    _versionTimer = null;
    if (payload.isNotEmpty && payload[0] >= 2) {
      log.info('Protocolo SPP versión ${payload[0]}');
      _v2 = true;
      _window.clear();
      _setState(LinkState.startingSession);
      _write(SppV2.encodeFrame(SppV2.typeSessionConfig, 0, SppV2.sessionConfigPayload(SppV2.opStartSessionRequest)));
      return;
    }
    log.info('Protocolo SPP versión 1');
    _startHandshake();
  }

  // ----------------------------------------------------------------- auth

  void _startHandshake() {
    _setState(LinkState.authenticating);
    final nonce = Uint8List.fromList(List.generate(16, (_) => _random.nextInt(256)));
    _phoneNonce = nonce;
    sendCommand(buildNonceCommand(nonce));
  }

  static Command buildNonceCommand(Uint8List nonce) => Command(
    type: CommandType.auth,
    subtype: AuthSubtype.nonce,
    auth: Account(appVerify: Auth_AppVerify(nonce: nonce)),
  );

  /// Builds the reply to the watch nonce, or null if the watch's HMAC is
  /// wrong (which means the key does not match).
  static (Command, SessionKeys)? buildAuthReply(
    Uint8List secret,
    Uint8List phoneNonce,
    Auth_DeviceVerify verify,
    PhoneIdentity identity,
  ) {
    final watchNonce = Uint8List.fromList(verify.nonce);
    final keys = SessionKeys.derive(secret, phoneNonce, watchNonce);
    final expected = keys.expectedWatchHmac(phoneNonce, watchNonce);
    final got = verify.hmac;
    if (expected.length != got.length) return null;
    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected[i] ^ got[i];
    }
    if (diff != 0) return null;
    final info = CompanionDevice(
      unknown1: 0,
      phoneApiLevel: identity.apiLevel,
      phoneName: identity.model,
      unknown3: 224,
      region: identity.region.toUpperCase(),
    );
    final confirm = Auth_AppConfirm(
      encryptedNonces: keys.appConfirmHmac(phoneNonce, watchNonce),
      encryptedDeviceInfo: keys.encrypt(info.writeToBuffer(), 0),
    );
    return (
      Command(
        type: CommandType.auth,
        subtype: AuthSubtype.auth,
        auth: Account(appConfirm: confirm),
      ),
      keys,
    );
  }

  void _onAuthCommand(Command cmd) {
    switch (cmd.subtype) {
      case AuthSubtype.nonce:
        final nonce = _phoneNonce;
        if (nonce == null || !cmd.auth.hasDeviceVerify()) {
          _fail(const AuthFailed('El reloj respondió sin su parte del saludo.'));
          return;
        }
        final reply = buildAuthReply(secretKey, nonce, cmd.auth.deviceVerify, identity);
        if (reply == null) {
          log.error('La llave no coincide con el reloj');
          _fail(const AuthFailed('La llave de autenticación no coincide con este reloj.'));
          transport.disconnect();
          return;
        }
        _keys = reply.$2;
        sendCommand(reply.$1);
      case AuthSubtype.auth || AuthSubtype.sendUserId:
        if (cmd.subtype == AuthSubtype.auth || cmd.auth.status == 1) {
          _encrypted = cmd.subtype == AuthSubtype.auth;
          log.info('Autenticado');
          _setState(LinkState.ready);
          final r = _ready;
          if (r != null && !r.isCompleted) r.complete();
        } else {
          _fail(AuthFailed('El reloj rechazó la llave (estado ${cmd.status}).'));
          transport.disconnect();
        }
      default:
        log.info('Subtipo de autenticación desconocido ${cmd.subtype}');
    }
  }
}
