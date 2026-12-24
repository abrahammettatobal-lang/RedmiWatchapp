// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Runs on the PC. The PC never talks to the watch directly: every call goes
// to the paired phone, which does it on the watch.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import '../core/log/packet_log.dart';
import '../domain/models.dart';
import '../services/claude_chat.dart';
import '../services/prefs.dart';
import '../services/watch_api.dart';
import 'codec.dart';
import 'discovery.dart';
import 'hub_server.dart' show SecretStore, SystemSecretStore, WebSocketFrameChannel;
import 'rpc.dart';
import 'secure_link.dart';

typedef Connector = Future<FrameChannel> Function(String host, int port);

Future<FrameChannel> webSocketConnector(String host, int port) async {
  final ws = await WebSocket.connect('ws://$host:$port/metta').timeout(const Duration(seconds: 8));
  return WebSocketFrameChannel(ws);
}

/// The PC's pairing with a phone: who we are, and the token the phone gave us.
class PanelPairing {
  PanelPairing({required this.prefs, SecretStore? store, Connector? connector})
    : _store = store ?? SystemSecretStore(),
      _connector = connector ?? webSocketConnector;

  final AppPrefs prefs;
  final SecretStore _store;
  final Connector _connector;

  static const _kId = 'panel_id';
  static const _kToken = 'panel_token';

  Future<String> clientId() async {
    var id = await _store.read(_kId);
    if (id == null || id.isEmpty) {
      id = base64Url.encode(randomBytes(12));
      await _store.write(_kId, id);
    }
    return id;
  }

  Future<bool> get isPaired async => prefs.hubHost != null && await _store.read(_kToken) != null;

  static String clientName() {
    try {
      final h = Platform.localHostname;
      return h.isEmpty ? 'PC' : h;
    } catch (_) {
      return 'PC';
    }
  }

  /// Pairs with the phone at [host] using the code the phone shows.
  Future<String> pair(String host, int port, String code) async {
    final ch = await _connector(host, port);
    final link = await clientHandshake(
      ch,
      clientId: await clientId(),
      clientName: clientName(),
      secret: PairingCodeSecret(code),
    );
    final token = link.newToken;
    await link.close();
    if (token == null) throw const LinkException('El teléfono no entregó la llave de esta PC.');
    await _store.write(_kToken, base64Encode(token));
    prefs
      ..hubHost = host
      ..hubPort = port
      ..hubName = link.peerName;
    return link.peerName;
  }

  /// Opens an authenticated link to the paired phone. If the saved address
  /// fails, looks for the phone on the network again (its IP may change).
  Future<SecureLink> open() async {
    final tokenB64 = await _store.read(_kToken);
    final host = prefs.hubHost;
    if (tokenB64 == null || host == null) throw const LinkException('Esta PC no está emparejada con un teléfono.');
    final token = TokenSecret(base64Decode(tokenB64));
    final id = await clientId();
    try {
      final ch = await _connector(host, prefs.hubPort);
      return await clientHandshake(ch, clientId: id, clientName: clientName(), secret: token);
    } on LinkException catch (e) {
      if (e.badSecret) rethrow;
    } catch (_) {}
    // Same phone, new address?
    for (final a in await discoverHubs()) {
      if (a.name != prefs.hubName && a.host == host) continue;
      try {
        final ch = await _connector(a.host, a.port);
        final link = await clientHandshake(ch, clientId: id, clientName: clientName(), secret: token);
        prefs
          ..hubHost = a.host
          ..hubPort = a.port;
        return link;
      } catch (_) {}
    }
    throw LinkException('No encuentro tu teléfono en $host. ¿Está en la misma red y con la app abierta?');
  }

  Future<void> unpair() async {
    await _store.delete(_kToken);
    prefs
      ..hubHost = null
      ..hubName = null;
  }
}

/// [WatchApi] that forwards everything to the phone.
class RemoteWatch implements WatchApi {
  RemoteWatch({required this.pairing, required this.prefs, this._log, this.onClaude});

  /// Answers the watch's questions on this PC; the phone asks for it.
  final ClaudeAnswer? onClaude;

  final PanelPairing pairing;
  final AppPrefs prefs;
  final PacketLog? _log;

  RpcPeer? _rpc;
  final _phase = StreamController<ConnectionPhase>.broadcast();
  final _events = StreamController<WatchEvent>.broadcast();
  final _hubState = StreamController<Map<String, Object?>>.broadcast();
  final _installs = <String, StreamController<InstallProgress>>{};
  final _subs = <StreamSubscription<dynamic>>[];
  Map<String, Object?> lastHubState = const {};
  String hubName = '';
  bool _wantMedia = false;

  /// The phone's view of the watch (phase, battery, model...).
  Stream<Map<String, Object?>> get hubState => _hubState.stream;

  bool get linked => !(_rpc?.isClosed ?? true);

  @override
  Stream<ConnectionPhase> get phase => _phase.stream;
  @override
  Stream<WatchEvent> get events => _events.stream;

  /// Public for tests: uses an already-open link.
  Future<void> connectWith(SecureLink link) => _start(link);

  @override
  Future<void> connect() async {
    _addPhase(ConnectionPhase.connecting);
    final SecureLink link;
    try {
      link = await pairing.open();
    } on LinkException catch (e) {
      _addPhase(ConnectionPhase.failed);
      throw WatchException(e.message, e);
    } catch (e) {
      _addPhase(ConnectionPhase.failed);
      throw WatchException('No pude conectar con tu teléfono: $e', e);
    }
    await _start(link);
  }

  void _addPhase(ConnectionPhase p) {
    if (!_phase.isClosed) _phase.add(p);
  }

  Future<void> _start(SecureLink link) async {
    final rpc = RpcPeer(link, handler: _handle);
    _rpc = rpc;
    hubName = link.peerName;
    _subs.add(rpc.events.listen(_onEvent));
    unawaited(
      rpc.done.then((_) {
        if (identical(_rpc, rpc)) {
          for (final c in _installs.values) {
            c.addError(const WatchException('Se cortó la conexión con el teléfono.'));
            c.close();
          }
          _installs.clear();
          if (!_phase.isClosed) _phase.add(ConnectionPhase.failed);
        }
      }),
    );
    final Map<String, Object?> hello;
    try {
      hello = (await rpc.call('hello') as Map).cast<String, Object?>();
    } on Object catch (e) {
      // Don't leave a half-open link behind.
      _rpc = null;
      await rpc.close();
      throw WatchException(e is RpcError ? e.message : 'El teléfono no contestó el saludo: $e', e);
    }
    prefs.applyAllShared(((hello['prefs'] as Map?) ?? const {}).cast<String, Object?>());
    _applyState(((hello['state'] as Map?) ?? const {}).cast<String, Object?>());
    if (_wantMedia) unawaited(rpc.call('media.claim', {'on': true}).catchError((Object _) => null));
    try {
      final recent = await rpc.call('log.recent');
      _addLog(recent);
    } catch (_) {}
  }

  /// Why the watch is not usable yet, from the phone's point of view.
  String? get hubProblem {
    final s = lastHubState;
    if (!linked) return 'Sin conexión con el teléfono.';
    if (s['phase'] == ConnectionPhase.ready.name) return null;
    if (s['paired'] != true) {
      return 'El teléfono aún no tiene un reloj configurado. Configúralo en la app del teléfono.';
    }
    return (s['error'] as String?) ?? 'El teléfono se está conectando al reloj…';
  }

  void _applyState(Map<String, Object?> s) {
    lastHubState = s;
    if (!_hubState.isClosed) _hubState.add(s);
    final p = ConnectionPhase.values.where((e) => e.name == s['phase']).firstOrNull ?? ConnectionPhase.idle;
    // The PC is "ready" only when the phone has the watch.
    if (!_phase.isClosed) _phase.add(p == ConnectionPhase.idle ? ConnectionPhase.failed : p);
  }

  void _onEvent((String, Object?) e) {
    final (name, data) = e;
    switch (name) {
      case 'state':
        _applyState((data! as Map).cast<String, Object?>());
      case 'watch':
        final ev = Codec.toWatchEvent(data);
        if (ev != null && !_events.isClosed) _events.add(ev);
      case 'prefs':
        prefs.applyAllShared((data! as Map).cast<String, Object?>());
      case 'log':
        _addLog(data);
      case 'install':
        final m = (data! as Map).cast<String, Object?>();
        final c = _installs['${m['u']}'];
        if (c == null) return;
        if (m['p'] != null) c.add(Codec.toProgress(m['p']));
        if (m['error'] != null) {
          c.addError(WatchException('${m['error']}'));
          c.close();
          _installs.remove('${m['u']}');
        } else if (m['done'] == true) {
          c.close();
          _installs.remove('${m['u']}');
        }
    }
  }

  /// The only thing the phone asks of the PC.
  Future<Object?> _handle(String method, Map<String, Object?> p) async {
    final answer = onClaude;
    if (method != 'claude.ask' || answer == null || !prefs.claudeEnabled) {
      throw const RpcError('Esta PC no tiene encendido "Claude en el reloj".');
    }
    return answer('${p['q']}', [
      for (final t in (p['h'] as List? ?? const []).whereType<List<Object?>>())
        if (t.length == 2) (q: '${t[0]}', a: '${t[1]}'),
    ]);
  }

  void _addLog(Object? data) {
    final log = _log;
    if (log == null || data is! List) return;
    for (final e in data.whereType<Map<Object?, Object?>>()) {
      final text = '[teléfono] ${e['x']}';
      e['d'] == 'error' ? log.error(text) : log.info(text);
    }
  }

  RpcPeer get _r {
    final r = _rpc;
    if (r == null || r.isClosed) throw const WatchException('Sin conexión con el teléfono.');
    return r;
  }

  Future<Object?> _call(String m, [Map<String, Object?> p = const {}]) async {
    try {
      return await _r.call(m, p);
    } on RpcError catch (e) {
      throw WatchException(e.message, e);
    }
  }

  /// Asks the phone to reconnect to the watch.
  Future<void> reconnectWatch() => _call('watch.reconnect');

  /// Sends one shared setting to the phone.
  Future<void> setSharedPref(String key, Object? value) => _call('prefs.set', {'key': key, 'value': value});

  /// Asks the phone to fetch the weather now with its settings.
  Future<void> refreshWeather() => _call('weather.refresh');

  /// Tells the phone that this PC answers (or no longer answers) with Claude.
  Future<void> claimClaude(bool on) async {
    if (linked) await _call('claude.claim', {'on': on});
  }

  /// Tells the phone that this PC handles the watch's music buttons.
  Future<void> claimMedia(bool on) async {
    _wantMedia = on;
    if (linked) await _call('media.claim', {'on': on});
  }

  @override
  Future<void> disconnect() async {
    for (final s in _subs) {
      await s.cancel();
    }
    _subs.clear();
    final r = _rpc;
    _rpc = null;
    await r?.close();
    if (!_phase.isClosed) _phase.add(ConnectionPhase.idle);
  }

  Future<void> dispose() async {
    await disconnect();
    await _phase.close();
    await _events.close();
    await _hubState.close();
  }

  @override
  Future<DeviceInfo> deviceInfo() async => Codec.toDeviceInfo(await _call('deviceInfo'));
  @override
  Future<BatteryState> battery() async => Codec.toBattery(await _call('battery'));
  @override
  Future<void> syncTime(DateTime now, String timeZone) async {} // the phone keeps the watch's time
  @override
  Future<void> showNotification(WatchNotification n) => _call('showNotification', {'n': Codec.notification(n)});
  @override
  Future<void> removeNotification(int id) => _call('removeNotification', {'id': id});
  @override
  Future<void> showCall(IncomingCall call) => _call('showCall', {'c': Codec.call(call)});
  @override
  Future<void> findWatch(bool start) => _call('findWatch', {'on': start});
  @override
  Future<List<Alarm>> alarms() async => [for (final a in (await _call('alarms') as List)) Codec.toAlarm(a)];
  @override
  Future<void> saveAlarm(Alarm alarm) => _call('saveAlarm', {'a': Codec.alarm(alarm)});
  @override
  Future<void> deleteAlarm(int id) => _call('deleteAlarm', {'id': id});

  @override
  Future<List<WatchReminder>> reminders() async => [
    for (final r in (await _call('reminders') as List)) Codec.toReminder(r),
  ];

  @override
  Future<void> saveReminder(WatchReminder reminder) => _call('saveReminder', {'r': Codec.reminder(reminder)});

  @override
  Future<void> deleteReminder(int id) => _call('deleteReminder', {'id': id});
  @override
  Future<List<WorldClock>> worldClocks() async => [
    for (final c in (await _call('worldClocks') as List)) Codec.toClock(c),
  ];
  @override
  Future<void> setWorldClocks(List<WorldClock> clocks) => _call('setWorldClocks', {
    'c': [for (final c in clocks) Codec.clock(c)],
  });
  @override
  Future<void> sendWeather(WeatherReport report) => _call('sendWeather', {'w': Codec.weather(report)});
  @override
  Future<void> sendMedia(MediaInfo info) => _call('sendMedia', {'m': Codec.media(info)});
  @override
  Future<HealthBatch> fetchHealth({DateTime? since}) async =>
      Codec.toHealth(await _call('health.fetch', {'since': since?.millisecondsSinceEpoch}));
  @override
  Future<List<InstalledApp>> installedApps() async => [
    for (final a in (await _call('installedApps') as List)) Codec.toApp(a),
  ];

  static const chunkSize = 256 * 1024;

  @override
  Stream<InstallProgress> install(Uint8List file, InstallableKind kind, {String? fileName}) async* {
    final u =
        '${await _call('install.begin', {'name': fileName ?? 'archivo', 'kind': kind.name, 'size': file.length})}';
    for (var off = 0; off < file.length; off += chunkSize) {
      final end = off + chunkSize < file.length ? off + chunkSize : file.length;
      await _call('install.chunk', {'u': u, 'data': Codec.bytes(Uint8List.sublistView(file, off, end))});
      yield InstallProgress(end, file.length, 'Enviando al teléfono');
    }
    final c = StreamController<InstallProgress>();
    _installs[u] = c;
    await _call('install.run', {'u': u});
    yield* c.stream;
  }

  @override
  Future<void> uninstall(String packageName) => _call('uninstall', {'pkg': packageName});
  @override
  Future<void> setActiveWatchface(String packageName) => _call('setActiveWatchface', {'pkg': packageName});
  @override
  Future<void> setCalendar(List<CalendarEntry> events) => _call('setCalendar', {
    'e': [for (final e in events) Codec.event(e)],
  });
  @override
  Future<void> setContacts(List<WatchContact> contacts) => _call('setContacts', {
    'c': [for (final c in contacts) Codec.contact(c)],
  });
  @override
  Future<WatchSettings> settings() async => Codec.toSettings(await _call('settings'));
  @override
  Future<void> updateSettings(WatchSettings changes) => _call('updateSettings', {'s': Codec.settings(changes)});
  @override
  Future<void> nudge(String title, String body) => _call('nudge', {'title': title, 'body': body});
  @override
  Future<void> setCannedReplies(List<String> replies) => _call('setCannedReplies', {'r': replies});
  @override
  Future<void> sendAppMessage(String packageName, Uint8List payload, {bool open = false}) =>
      _call('sendAppMessage', {'pkg': packageName, 'data': Codec.bytes(payload), 'open': open});
  @override
  Future<void> setDnd(bool on) => _call('setDnd', {'on': on});
}
