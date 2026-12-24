// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'brand.dart';
import '../core/auth/auth_key.dart';
import '../core/log/packet_log.dart';
import '../core/protocol/xiaomi_link.dart';
import '../core/transport/ble_transport.dart';
import '../core/transport/spp_transport.dart';
import '../core/transport/transport.dart';
import '../core/xiaomi_watch.dart';
import '../data/database.dart';
import '../domain/models.dart';
import '../platform/channels.dart';
import '../services/claude_chat.dart';
import '../services/claude_cli.dart';
import '../services/heart_rate_plan.dart';
import '../services/notification_bridge.dart';
import '../services/prefs.dart';
import '../services/simulated_watch.dart';
import '../services/watch_api.dart';
import '../services/weather/open_meteo.dart';
import '../remote/codec.dart';
import '../features/pc/pc_features.dart';
import '../remote/hub_server.dart';
import '../remote/remote_watch.dart';

/// What this copy of the app does.
enum AppRole {
  /// The device that talks to the watch: the phone, or a PC set to connect
  /// to the watch itself. Other PCs can connect to it.
  hub,

  /// The PC: a control panel for the phone. It never talks to the watch.
  panel,
}

/// Windows is a panel for the phone unless it is set to connect to the watch
/// directly ([AppPrefs.pcDirect]).
AppRole defaultRole([AppPrefs? prefs]) =>
    isLinuxDesktop || (isComputer && !(prefs?.pcDirect ?? false)) ? AppRole.panel : AppRole.hub;

/// Linux: a panel of the phone over the local network (no direct Bluetooth yet).
bool get isLinuxDesktop => !kIsWeb && Platform.isLinux && !Platform.environment.containsKey('FLUTTER_TEST');

/// Windows or macOS: the builds with their own native side for Bluetooth,
/// notifications and the system.
bool get isComputer => !kIsWeb && (Platform.isWindows || Platform.isMacOS);

/// Opens the app again (after switching how the PC connects).
Future<void> restartApp() async {
  final exe = Platform.resolvedExecutable;
  if (Platform.isMacOS) {
    // .../Zinarix Watch.app/Contents/MacOS/Zinarix Watch -> the .app bundle.
    final i = exe.lastIndexOf('.app/');
    final app = i < 0 ? exe : exe.substring(0, i + 4);
    await Process.start('/bin/sh', ['-c', 'sleep 1; open -n "\$0"', app], mode: ProcessStartMode.detached);
    exit(0);
  }
  if (exe.toLowerCase().contains(r'\windowsapps\')) {
    const script =
        r"Start-Sleep -Seconds 1; $p = Get-AppxPackage -Name Zinarix.ZinarixWatch; "
        r"if ($p) { Start-Process ('shell:AppsFolder\' + $p.PackageFamilyName + '!ZinarixWatch') }";
    await Process.start('powershell.exe', [
      '-NoProfile',
      '-WindowStyle',
      'Hidden',
      '-Command',
      script,
    ], mode: ProcessStartMode.detached);
  } else {
    await Process.start(exe, const [], mode: ProcessStartMode.detached);
  }
  exit(0);
}

/// What the screens show about the connection.
@immutable
class SessionState {
  const SessionState({
    this.phase = ConnectionPhase.idle,
    this.saved,
    this.simulator = false,
    this.battery,
    this.info,
    this.error,
    this.lastHealthSync,
    this.syncingHealth = false,
    this.live,
  });

  final ConnectionPhase phase;
  final SavedWatch? saved;
  final bool simulator;
  final BatteryState? battery;
  final DeviceInfo? info;
  final String? error;
  final DateTime? lastHealthSync;
  final bool syncingHealth;

  /// Today's totals straight from the watch, when it is connected.
  final LiveStats? live;

  bool get ready => phase == ConnectionPhase.ready;
  bool get paired => saved != null || simulator;

  SessionState copyWith({
    ConnectionPhase? phase,
    SavedWatch? saved,
    bool clearSaved = false,
    bool? simulator,
    BatteryState? battery,
    DeviceInfo? info,
    String? error,
    bool clearError = false,
    DateTime? lastHealthSync,
    bool? syncingHealth,
    LiveStats? live,
    bool clearLive = false,
  }) => SessionState(
    phase: phase ?? this.phase,
    saved: clearSaved ? null : (saved ?? this.saved),
    simulator: simulator ?? this.simulator,
    battery: battery ?? this.battery,
    info: info ?? this.info,
    error: clearError ? null : (error ?? this.error),
    lastHealthSync: lastHealthSync ?? this.lastHealthSync,
    syncingHealth: syncingHealth ?? this.syncingHealth,
    live: clearLive ? null : (live ?? this.live),
  );
}

/// Owns the watch connection and everything wired to it (notification
/// forwarding, calls, media, weather, PC features). One per app.
class WatchSession extends ChangeNotifier {
  WatchSession({
    required this.prefs,
    required this.db,
    AuthKeyStore? keys,
    PacketLog? log,
    AppRole? role,
    SecretStore? secrets,
    this._startHub = true,
  }) : keys = keys ?? AuthKeyStore(),
       log = log ?? PacketLog(),
       role = role ?? defaultRole(prefs),
       _secrets = secrets {
    prefs.onChanged = _onPrefChanged;
    if (this.role == AppRole.panel) pairing = PanelPairing(prefs: prefs, store: secrets);
  }

  final AppRole role;
  final SecretStore? _secrets;
  final bool _startHub;
  bool get isPanel => role == AppRole.panel;

  /// Phone: the server PCs connect to.
  HubServer? hub;

  /// PC: the pairing with the phone.
  PanelPairing? pairing;

  /// PC: the phone link, when connected.
  RemoteWatch? get remote => _watch is RemoteWatch ? _watch as RemoteWatch : null;

  final AppPrefs prefs;
  final AppDatabase db;
  final AuthKeyStore keys;
  final PacketLog log;

  SessionState _state = const SessionState();
  SessionState get state => _state;
  WatchApi? _watch;
  WatchApi? get watch => _watch;
  bool _appVisible = false;

  /// The app's screen is open (or not). Live totals, which keep the watch's
  /// heart rate sensor on, stream only while it is.
  void setAppVisible(bool visible) {
    if (_appVisible == visible) return;
    _appVisible = visible;
    final x = xiaomi;
    if (x != null && _state.ready) x.health.setLive(visible);
  }

  final heartRatePlan = HeartRatePlan();
  Timer? _hrTimer;
  Completer<void>? _liveWaiter;

  /// How often the steps are read to tell rest from movement.
  static const hrCheckEvery = Duration(minutes: 3);

  /// Heart rate every 10 minutes at rest, every minute while moving. Starts at
  /// rest on each connection and then follows the steps.
  Future<void> _startHeartRatePlan(WatchApi w) async {
    _hrTimer?.cancel();
    _hrTimer = null;
    heartRatePlan.reset();
    if (!prefs.hrAdaptive || prefs.simulator || xiaomi == null) return;
    await _setHeartRateInterval(w, HeartRatePlan.restMin);
    _hrTimer = Timer.periodic(hrCheckEvery, (_) => unawaited(_checkSteps()));
  }

  Future<void> _setHeartRateInterval(WatchApi w, int minutes) async {
    try {
      await w.updateSettings(WatchSettings(heartRateMonitoring: true, heartRateIntervalMin: minutes));
      log.info(
        minutes == HeartRatePlan.activeMin
            ? 'Te estás moviendo: el reloj mide el ritmo cardiaco cada minuto.'
            : 'Ritmo cardiaco cada $minutes minutos en reposo.',
      );
    } on Object catch (e) {
      log.error('No pude cambiar cada cuánto mide el ritmo cardiaco: $e');
    }
  }

  /// Reads today's steps with a short burst of live totals (they keep the
  /// heart rate sensor on, so only for a few seconds), unless the app is open
  /// and they are streaming already.
  Future<void> _checkSteps() async {
    final x = xiaomi;
    if (x == null || !_state.ready || !prefs.hrAdaptive) return;
    if (!_appVisible) {
      final waiter = _liveWaiter = Completer<void>();
      x.health.setLive(true);
      await waiter.future.timeout(const Duration(seconds: 10), onTimeout: () {});
      _liveWaiter = null;
      if (!_appVisible && _state.ready) x.health.setLive(false);
    }
  }

  void _onLiveSteps(LiveStats stats) {
    final waiter = _liveWaiter;
    if (waiter != null && !waiter.isCompleted) waiter.complete();
    if (!prefs.hrAdaptive) return;
    final change = heartRatePlan.update(stats.steps, stats.time);
    final w = _watch;
    if (change != null && w != null && _state.ready) unawaited(_setHeartRateInterval(w, change));
  }

  /// The heart rate switch in Ajustes: on, the app follows rest and movement;
  /// off, the interval stays as picked there.
  Future<void> setHeartRateAdaptive(bool on) async {
    prefs.hrAdaptive = on;
    final w = _watch;
    if (w != null && _state.ready && !isPanel) await _startHeartRatePlan(w);
  }

  XiaomiWatch? get xiaomi => _watch is XiaomiWatch ? _watch as XiaomiWatch : null;

  final _subs = <StreamSubscription<dynamic>>[];
  NotificationBridge? _bridge;

  /// The watch's conversation with Claude; kept across reconnections.
  late final claudeChat = ClaudeChat(answer: _answerClaude);

  Future<String> answerWithClaudeHere(String question, List<ClaudeTurn> history) =>
      ClaudeCli(path: prefs.claudePath, model: prefs.claudeModel).ask(question, history: history);

  /// This computer answers itself; a phone asks a paired PC.
  Future<String> _answerClaude(String question, List<ClaudeTurn> history) {
    if (isComputer && prefs.claudeEnabled) return answerWithClaudeHere(question, history);
    final h = hub;
    if (h == null) {
      throw const ClaudeException('Enciende "Permitir PC en esta red" en el Panel de PC del teléfono.');
    }
    return h.askPc(question, history);
  }

  /// PC: tells the phone whether this computer answers for the watch.
  Future<void> applyClaude() async {
    await remote
        ?.claimClaude(prefs.claudeEnabled)
        .catchError((Object e) => log.error('No pude avisar al teléfono: $e'));
  }

  PcFeatures? _pc;
  PcFeatures? get pc => _pc;

  /// Messages from the .rpk developer folder watcher.
  final devLog = StreamController<String>.broadcast();

  /// Applies changed PC feature settings (dev folder, break reminder...).
  void restartPcFeatures() {
    final w = _watch;
    if (_pc == null || w == null) return;
    _pc!.stop();
    _pc = PcFeatures(session: this, watch: w)..start();
  }

  /// Applies a changed weather interval or place.
  void restartWeather() {
    if (isPanel) {
      unawaited(remote?.refreshWeather().catchError((Object _) {}));
      return;
    }
    _weatherTimer?.cancel();
    if (_watch == null || !_state.ready) return;
    _weatherTimer = Timer.periodic(Duration(minutes: prefs.weatherIntervalMin.clamp(15, 360)), (_) => sendWeather());
    unawaited(sendWeather());
  }

  Timer? _weatherTimer;
  Timer? _reconnectTimer;
  int _reconnectAttempt = 0;
  bool _wantConnected = false;
  final weatherClient = OpenMeteoClient();
  final notifications = NotificationChannel();
  final calls = CallChannel();
  final media = MediaChannel();
  final system = SystemChannel();
  MediaInfo? _lastMedia;

  /// Events from the watch, for screens that want them (find phone, etc.).
  final _events = StreamController<WatchEvent>.broadcast();
  Stream<WatchEvent> get events => _events.stream;

  bool _disposed = false;

  void _set(SessionState s) {
    if (_disposed) return;
    _state = s;
    notifyListeners();
  }

  Future<void> init() async {
    if (isPanel) {
      if (await pairing!.isPaired) {
        _set(_state.copyWith(saved: _hubAsSaved()));
        unawaited(connect());
      }
      return;
    }
    final saved = await keys.load();
    _set(_state.copyWith(saved: saved?.$1, simulator: prefs.simulator));
    if (_startHub && !kIsWeb && prefs.hubEnabled) unawaited(startHub());
    if (prefs.simulator || saved != null) unawaited(connect());
  }

  SavedWatch _hubAsSaved() => SavedWatch(prefs.hubHost ?? '', prefs.hubName ?? 'Teléfono', 'hub');

  /// Phone: lets PCs connect (local network only).
  Future<void> startHub() async {
    if (isPanel || hub != null) return;
    final h = HubServer(session: this, store: _secrets);
    try {
      await h.start();
      hub = h;
    } catch (e) {
      log.error('No pude abrir el panel para PC: $e');
    }
    notifyListeners();
  }

  Future<void> stopHub() async {
    final h = hub;
    hub = null;
    await h?.stop();
    notifyListeners();
  }

  /// PC: pairs with the phone that shows [code].
  Future<String> pairPhone(String host, int port, String code) async {
    final name = await pairing!.pair(host, port, code);
    _set(_state.copyWith(saved: _hubAsSaved(), clearError: true));
    await connect();
    return name;
  }

  void _onPrefChanged(String key, Object? value) {
    if (!AppPrefs.sharedKeys.contains(key)) return;
    if (isPanel) {
      unawaited(
        remote?.setSharedPref(key, value).catchError((Object e) => log.error('No pude guardar en el teléfono: $e')),
      );
    } else {
      hub?.broadcastPref(key, value);
    }
  }

  Future<void> pair(SavedWatch watch, AuthKey key) async {
    await keys.save(watch, key);
    prefs.simulator = false;
    _set(_state.copyWith(saved: watch, simulator: false, clearError: true));
    await connect();
  }

  Future<void> useSimulator(bool on) async {
    await disconnect();
    prefs.simulator = on;
    _set(_state.copyWith(simulator: on, clearError: true));
    if (on || _state.saved != null) await connect();
  }

  Future<void> forget() async {
    await disconnect();
    if (isPanel) {
      await pairing!.unpair();
    } else {
      await keys.clear();
    }
    _set(const SessionState());
  }

  WatchTransport _transportFor(SavedWatch w) => w.transport == 'ble' ? BleTransport() : SppTransport();

  /// Bumped by every [connect]; a connect that finds it changed was
  /// overtaken by a newer one (a tap during an automatic retry) and gives up,
  /// so two connections never run side by side.
  int _connectGen = 0;

  Future<void> connect() async {
    final gen = ++_connectGen;
    _wantConnected = true;
    _reconnectTimer?.cancel();
    await _teardown();
    if (gen != _connectGen) return;
    if (!kIsWeb && Platform.isAndroid && !prefs.simulator && !isPanel) {
      // Keeps the app alive with the screen off (foreground service).
      unawaited(system.setBackgroundService(true).catchError((Object _) {}));
    }
    final WatchApi w;
    if (isPanel) {
      if (!await pairing!.isPaired) {
        _set(_state.copyWith(phase: ConnectionPhase.idle, clearSaved: true));
        return;
      }
      final r = RemoteWatch(pairing: pairing!, prefs: prefs, log: log, onClaude: answerWithClaudeHere);
      _subs.add(r.hubState.listen(_onHubState));
      w = r;
    } else if (prefs.simulator) {
      w = SimulatedWatch();
    } else {
      final saved = await keys.load();
      if (saved == null) {
        _set(_state.copyWith(phase: ConnectionPhase.idle, clearSaved: true));
        return;
      }
      w =
          XiaomiWatch(
              transport: _transportFor(saved.$1),
              deviceId: saved.$1.deviceId,
              secretKey: saved.$2.bytes,
              identity: PhoneIdentity(model: _hostName(), apiLevel: 34, region: 'MX'),
              log: log,
              onRawHealthFile: _keepRawHealthFile,
            )
            ..profile = prefs.profile
            ..phoneZone = phoneZone
            ..clockCorrectionMinutes = prefs.clockCorrection
            ..onClockCorrectionChanged = ((m) => prefs.clockCorrection = m)
            ..onProfileChanged = ((p) => prefs.profile = p);
    }
    if (gen != _connectGen) {
      await _disposeWatch(w);
      return;
    }
    _watch = w;
    _subs
      ..add(
        w.phase.listen((p) {
          final gone = p == ConnectionPhase.failed || p == ConnectionPhase.idle;
          _set(_state.copyWith(phase: p, clearLive: gone));
          if (gone) _scheduleReconnect();
        }),
      )
      ..add(w.events.listen(_onEvent));
    _set(_state.copyWith(phase: ConnectionPhase.connecting, clearError: true));
    try {
      await w.connect();
      if (gen != _connectGen || !identical(_watch, w)) return;
      _reconnectAttempt = 0;
      if (w is RemoteWatch) {
        await _afterPanelConnect(w);
        return;
      }
      _set(_state.copyWith(phase: ConnectionPhase.ready, clearError: true));
      await _afterConnect(w);
    } on WatchException catch (e) {
      if (gen != _connectGen) return;
      log.error(e.message);
      _set(_state.copyWith(phase: ConnectionPhase.failed, error: e.message));
      if (!e.message.contains('llave') && !e.message.contains('emparejada')) _scheduleReconnect();
    } catch (e) {
      if (gen != _connectGen) return;
      log.error('$e');
      _set(_state.copyWith(phase: ConnectionPhase.failed, error: 'No pude conectar con el reloj: $e'));
      _scheduleReconnect();
    }
  }

  static String _hostName() {
    try {
      return Platform.localHostname.isEmpty ? appName : Platform.localHostname;
    } catch (_) {
      return appName;
    }
  }

  void _scheduleReconnect() {
    if (!_wantConnected || (prefs.simulator && !isPanel)) return;
    if (isPanel && (remote?.linked ?? false)) return; // the phone is there; its watch will come back
    if (_reconnectTimer?.isActive ?? false) return;
    final secs = [5, 10, 30, 60, 120][_reconnectAttempt.clamp(0, 4)];
    _reconnectAttempt++;
    _reconnectTimer = Timer(Duration(seconds: secs), connect);
  }

  Future<void> _afterConnect(WatchApi w) async {
    unawaited(w.battery().then((b) => _set(_state.copyWith(battery: b))).catchError((Object _) {}));
    unawaited(w.deviceInfo().then((i) => _set(_state.copyWith(info: i))).catchError((Object _) {}));
    // Each step on its own: one that fails must not leave the notifications,
    // the weather or the health sync unstarted.
    try {
      await w.syncTime(DateTime.now(), await timeZoneId());
    } on Object catch (e) {
      log.error('No pude poner la hora del reloj: $e');
    }
    if (!kIsWeb && (Platform.isAndroid || isComputer)) {
      _bridge = NotificationBridge(
        watch: w,
        db: db,
        prefs: prefs,
        source: notifications.changes,
        onReply: notifications.reply,
        onDismiss: notifications.dismiss,
        onAction: notifications.action,
        onAsk: claudeChat.ask,
        onLog: log.info,
      )..start();
      if (Platform.isAndroid) unawaited(checkPhoneNotifications());
      if (prefs.forwardCalls && CallChannel.supported) {
        _subs.add(calls.calls.listen((c) => w.showCall(c).catchError((Object _) {})));
      }
      if (prefs.syncMedia) {
        _subs.add(
          media.nowPlaying.listen((m) {
            _lastMedia = m;
            if (hub?.panelOwnsMedia ?? false) return;
            w.sendMedia(m).catchError((Object _) {});
          }, onError: (Object _) {}),
        );
      }
      _pc = PcFeatures(session: this, watch: w)..start();
    }
    await sendWeather();
    _weatherTimer = Timer.periodic(Duration(minutes: prefs.weatherIntervalMin.clamp(15, 360)), (_) => sendWeather());
    final contacts = loadContacts();
    if (contacts.isNotEmpty) {
      await w.setContacts(contacts).catchError((Object e) => log.error('No pude mandar los contactos: $e'));
    }
    // The watch offers these when answering; it starts with an empty list.
    await w.setCannedReplies(prefs.quickReplies).catchError((Object _) {});
    if (_appVisible) xiaomi?.health.setLive(true);
    unawaited(_startHeartRatePlan(w));
    unawaited(syncHealth());
    _startHealthTimer();
  }

  /// Sends a test notification to the watch; returns what to tell the user.
  /// On Android it also sends one through Android's own notifications, the
  /// way WhatsApp's go, and says where they stop when they don't arrive.
  Future<String> sendTestNotification() async {
    final b = _bridge;
    if (b == null || !_state.ready) return 'El reloj no está conectado.';
    try {
      await b.sendTest();
    } on Object catch (e) {
      log.error('No pude mandar el aviso de prueba: $e');
      return 'No pude mandar el aviso de prueba al reloj: $e';
    }
    if (kIsWeb || !Platform.isAndroid || isPanel) return 'Mandé un aviso de prueba al reloj.';
    final result = await _testAndroidPath(b);
    log.info('Prueba de avisos: $result');
    return 'Mandé un aviso de prueba directo al reloj.\n\n$result';
  }

  Future<String> _testAndroidPath(NotificationBridge b) async {
    Future<bool> tryOnce() async {
      final start = DateTime.now();
      final hh = '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
      if (!await notifications.postTest('Si ves esta también, los avisos del teléfono pasan ($hh).')) return false;
      for (var i = 0; i < 20; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 250));
        final t = b.lastTest;
        if (t != null && !t.at.isBefore(start)) return true;
      }
      return false;
    }

    var st = await notifications.status();
    if (st == null) return 'No pude revisar el lector de avisos de Android.';
    if (!st.access) {
      return 'Zinarix Watch no tiene el acceso a notificaciones del teléfono, así que no ve tus avisos ni tu música. '
          'Dalo en Ajustes > Acceso a notificaciones.';
    }
    if (!st.canPost) {
      return 'No pude probar el camino de Android porque Zinarix Watch no tiene permiso de mostrar notificaciones. '
          'El lector está ${st.connected ? 'conectado' : 'desconectado'} y ha recibido ${st.seen} avisos.';
    }
    if (!st.connected) {
      log.error('El lector de avisos de Android estaba desconectado; lo reconecto.');
      await notifications.forceRebind();
      await Future<void>.delayed(const Duration(seconds: 3));
    }
    var ok = await tryOnce();
    if (!ok) {
      await notifications.forceRebind();
      await Future<void>.delayed(const Duration(seconds: 3));
      ok = await tryOnce();
    }
    st = await notifications.status() ?? st;
    if (ok) {
      final skipped = b.lastTest?.skipped;
      return skipped == null
          ? 'También mandé otra por el camino de Android, como un WhatsApp. Si te llegaron las dos, los avisos sí pasan.'
          : 'Android sí le pasa los avisos a Zinarix Watch, pero no los mando al reloj porque $skipped.';
    }
    if (!st.connected) {
      return 'Android tiene desconectado el lector de avisos de Zinarix Watch, por eso no pasan tus avisos ni tu música. '
          'Intenté reconectarlo y no se dejó. Abre Ajustes > Acceso a notificaciones, apaga Zinarix Watch y vuelve '
          'a prenderlo. En Xiaomi también ayuda activar el Inicio automático y quitar el ahorro de batería de la app.';
    }
    if (!st.dartListening) {
      return 'Android sí entrega los avisos (${st.seen} desde que abrió la app), pero no llegan a la parte de la app '
          'que los manda. Cierra la app por completo y vuelve a abrirla.';
    }
    return 'Android tiene el lector conectado pero no le entregó la prueba (${st.seen} avisos desde que abrió la app). '
        'Apaga y vuelve a prender el acceso a notificaciones de Zinarix Watch.';
  }

  /// Phone: says in the log why its notifications might not reach the watch,
  /// and reconnects Android's notification listener when Android dropped it.
  Future<String?> checkPhoneNotifications({bool quiet = false}) async {
    try {
      if (!prefs.forwardNotifications) {
        const m = 'No paso las notificaciones del teléfono: "Enviar notificaciones" está apagado.';
        log.error(m);
        return m;
      }
      if (!await notifications.hasAccess()) {
        const m = 'Falta el permiso de acceso a notificaciones en el teléfono.';
        log.error(m);
        return m;
      }
      if (!await notifications.listenerConnected()) {
        log.error('Android tenía desconectado el lector de notificaciones; lo vuelvo a conectar.');
        await notifications.rebind();
        await Future<void>.delayed(const Duration(seconds: 3));
        if (!await notifications.listenerConnected()) {
          await notifications.forceRebind();
          await Future<void>.delayed(const Duration(seconds: 3));
        }
        if (!await notifications.listenerConnected()) {
          const m =
              'Android no deja conectar el lector de notificaciones. Apaga y vuelve a prender el acceso a '
              'notificaciones de Zinarix Watch.';
          log.error(m);
          return m;
        }
      }
      if (!quiet) log.info('Notificaciones del teléfono: listas para pasar al reloj.');
      return null;
    } on Object catch (e) {
      log.error('No pude revisar las notificaciones del teléfono: $e');
      return null;
    }
  }

  /// The watch only hands over its step count when asked, so ask now and then.
  void _startHealthTimer() {
    _healthTimer?.cancel();
    _healthTimer = Timer.periodic(healthSyncEvery, (_) {
      unawaited(syncHealth());
      // Android can drop the notification listener at any time; reconnect it.
      if (!kIsWeb && Platform.isAndroid && !isPanel) unawaited(checkPhoneNotifications(quiet: true));
    });
  }

  static const healthSyncEvery = Duration(minutes: 15);
  Timer? _healthTimer;

  /// PC: the link to the phone is up (the phone may still be reaching the watch).
  Future<void> _afterPanelConnect(RemoteWatch w) async {
    _onHubState(w.lastHubState);
    if (isComputer) {
      _bridge = NotificationBridge(
        watch: w,
        db: db,
        prefs: prefs,
        source: notifications.changes,
        onReply: notifications.reply,
        onDismiss: notifications.dismiss,
        onLog: log.info,
        enabled: () => prefs.forwardPcNotifications && _state.ready,
      )..start();
    }
    await applyPcMedia();
    await applyClaude();
    _pc = PcFeatures(session: this, watch: w)..start();
    if (_state.ready) unawaited(syncHealth());
    _startHealthTimer();
  }

  /// PC: starts or stops showing the PC's music on the watch.
  Future<void> applyPcMedia() async {
    final w = remote;
    if (w == null) return;
    _pcMediaSub?.cancel();
    _pcMediaSub = null;
    final on = prefs.syncPcMedia && MediaChannel.supported;
    await w.claimMedia(on || prefs.presenterMode).catchError((Object _) {});
    if (on) {
      _pcMediaSub = media.nowPlaying.listen((m) {
        _lastMedia = m;
        if (_state.ready) w.sendMedia(m).catchError((Object _) {});
      }, onError: (Object _) {});
    }
  }

  StreamSubscription<MediaInfo>? _pcMediaSub;

  void _onHubState(Map<String, Object?> s) {
    final wasReady = _state.ready;
    final phase = ConnectionPhase.values.where((e) => e.name == s['phase']).firstOrNull ?? ConnectionPhase.idle;
    final r = remote;
    final problem = r?.hubProblem;
    _set(
      SessionState(
        phase: (r?.linked ?? false)
            ? (phase == ConnectionPhase.idle ? ConnectionPhase.failed : phase)
            : ConnectionPhase.failed,
        saved: _hubAsSaved(),
        simulator: s['sim'] == true,
        battery: s['battery'] == null ? null : Codec.toBattery(s['battery']),
        info: s['info'] == null ? null : Codec.toDeviceInfo(s['info']),
        error: problem,
        lastHealthSync: _state.lastHealthSync,
        syncingHealth: _state.syncingHealth,
        live: s['live'] == null ? null : Codec.toLive(s['live']),
      ),
    );
    if (!wasReady && _state.ready) unawaited(syncHealth());
  }

  /// The zone id the watch understands. Dart only knows short names like
  /// "CST", which the watch doesn't, and then it shows the wrong hour.
  Future<({String zone, int? offsetMinutes})> phoneZone() async =>
      (zone: await timeZoneId(), offsetMinutes: kIsWeb ? null : await system.utcOffsetMinutes());

  Future<String> timeZoneId() async {
    final id = kIsWeb ? null : await system.timeZoneId();
    return zoneIdFor(id, DateTime.now());
  }

  static String zoneIdFor(String? platformId, DateTime now) {
    if (platformId != null && platformId.contains('/')) return platformId;
    final name = now.timeZoneName;
    if (name.contains('/')) return name;
    // Etc/GMT zones have the sign reversed: UTC-6 is Etc/GMT+6.
    final off = now.timeZoneOffset;
    if (off.inMinutes % 60 == 0) {
      final h = -off.inHours;
      return h == 0 ? 'Etc/UTC' : 'Etc/GMT${h > 0 ? '+' : ''}$h';
    }
    return 'Etc/UTC';
  }

  /// Raw health files are kept so they can be parsed again when the parsers
  /// improve, even after the watch deleted them.
  void _keepRawHealthFile(String name, Uint8List data) {
    () async {
      final dir = Directory('${(await getApplicationSupportDirectory()).path}${Platform.pathSeparator}salud_crudo');
      await dir.create(recursive: true);
      await File('${dir.path}${Platform.pathSeparator}$name').writeAsBytes(data, flush: true);
    }().catchError((Object e) => log.error('No pude guardar $name: $e'));
  }

  Future<void> _onEvent(WatchEvent e) async {
    if (!_events.isClosed) _events.add(e);
    final w = _watch;
    if (w == null) return;
    hub?.forwardWatchEvent(e);
    if (isPanel) return _onPanelEvent(e);
    switch (e) {
      case BatteryChanged(:final battery):
        _set(_state.copyWith(battery: battery));
      case LiveStatsChanged(:final stats):
        _onLiveSteps(stats);
        final old = _state.live;
        if (old != null &&
            old.steps == stats.steps &&
            old.calories == stats.calories &&
            old.heartRate == stats.heartRate &&
            old.isToday(stats.time)) {
          return;
        }
        _set(_state.copyWith(live: stats));
      case FindPhoneRequested(:final start):
        start
            ? await system.startRinging().catchError((Object _) {})
            : await system.stopRinging().catchError((Object _) {});
      case MediaCommandFromWatch(:final command):
        if (hub?.panelOwnsMedia ?? false) {
          // a PC handles the music buttons
          log.info(
            'El reloj mandó "${command.name}" a la música de la PC: la PC tiene la música o el modo presentador.',
          );
          return;
        }
        if (!MediaChannel.supported) return;
        await media.command(command).catchError((Object e) => log.error('No pude controlar la música: $e'));
      case CallActionFromWatch(:final accept, :final mute):
        if (!CallChannel.supported) return;
        await (mute ? calls.mute() : (accept ? calls.accept() : calls.reject())).catchError((Object _) {});
      case WeatherRequested():
        await sendWeather();
      case MediaInfoRequested():
        // Always answer, as Gadgetbridge does: without an answer the watch's
        // music screen has nothing to control.
        if (!(hub?.panelOwnsMedia ?? false)) await w.sendMedia(_lastMedia ?? const MediaInfo());
      case ContactLookupRequested(:final number):
        final match = loadContacts().where((c) => _sameNumber(c.number, number)).firstOrNull;
        xiaomi?.phonebook.answerLookup(number, match?.name);
      case HealthDataAvailable():
        break;
      default:
        break;
    }
  }

  /// PC: only the music buttons matter here; the phone handles the rest.
  Future<void> _onPanelEvent(WatchEvent e) async {
    if (e is MediaCommandFromWatch) {
      if (_pc?.handleMediaCommand(e.command) ?? false) return;
      if (prefs.syncPcMedia) await media.command(e.command).catchError((Object _) {});
    }
  }

  static bool _sameNumber(String a, String b) {
    String digits(String s) => s.replaceAll(RegExp(r'\D'), '');
    final da = digits(a), db = digits(b);
    if (da.isEmpty || db.isEmpty) return false;
    final n = da.length < db.length ? da.length : db.length;
    final k = n < 10 ? n : 10;
    return da.substring(da.length - k) == db.substring(db.length - k);
  }

  List<WatchContact> loadContacts() => decodeContacts(prefs.contactsJson);

  Future<void> sendWeather() async {
    if (isPanel) return remote?.refreshWeather().catchError((Object _) {});
    final place = prefs.weatherPlace;
    final w = _watch;
    if (place == null || w == null || !_state.ready) return;
    try {
      final r = await weatherClient.forecast(place);
      await w.sendWeather(r);
    } catch (e) {
      log.error('Clima: $e');
    }
  }

  Future<HealthBatch?> syncHealth() async {
    final w = _watch;
    if (w == null || !_state.ready || _state.syncingHealth) return null;
    _set(_state.copyWith(syncingHealth: true));
    try {
      // If the watch drops in the middle, the fetch may never finish; without
      // a limit the health data would not sync again until a restart.
      final batch = await w
          .fetchHealth(since: isPanel ? await db.lastSampleTime() : null)
          .timeout(const Duration(minutes: 5));
      await db.storeHealth(batch);
      final staleError = _state.error != null && _state.error == _healthError;
      _healthError = null;
      _set(_state.copyWith(syncingHealth: false, lastHealthSync: DateTime.now(), clearError: staleError));
      return batch;
    } catch (e) {
      log.error('Salud: $e');
      final msg = _healthError =
          'No pude leer los datos de salud: ${e is TimeoutException ? 'el reloj no terminó a tiempo' : e}';
      _set(_state.copyWith(syncingHealth: false, error: msg));
      return null;
    }
  }

  String? _healthError;

  Future<void> _teardown() async {
    _weatherTimer?.cancel();
    _healthTimer?.cancel();
    _hrTimer?.cancel();
    _hrTimer = null;
    for (final s in _subs) {
      await s.cancel();
    }
    _subs.clear();
    await _bridge?.stop();
    _bridge = null;
    await _pcMediaSub?.cancel();
    _pcMediaSub = null;
    _pc?.stop();
    _pc = null;
    final w = _watch;
    _watch = null;
    if (w != null) await _disposeWatch(w);
    if (_state.syncingHealth) _set(_state.copyWith(syncingHealth: false));
  }

  static Future<void> _disposeWatch(WatchApi w) async {
    try {
      if (w is XiaomiWatch) {
        await w.dispose();
      } else if (w is RemoteWatch) {
        await w.dispose();
      } else {
        await w.disconnect();
      }
    } catch (_) {}
  }

  Future<void> disconnect() async {
    _wantConnected = false;
    _reconnectTimer?.cancel();
    await _teardown();
    if (!kIsWeb && Platform.isAndroid && !isPanel) {
      unawaited(system.setBackgroundService(false).catchError((Object _) {}));
    }
    _set(_state.copyWith(phase: ConnectionPhase.idle));
  }

  @override
  void dispose() {
    unawaited(disconnect());
    _disposed = true;
    unawaited(hub?.stop());
    _events.close();
    devLog.close();
    super.dispose();
  }
}
