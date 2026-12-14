// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import '../domain/models.dart';
import 'watch_api.dart';

/// A watch that lives in memory. Used by the "modo simulador", by widget tests
/// and while developing UI without the real Redmi Watch 6 at hand.
class SimulatedWatch implements WatchApi {
  SimulatedWatch({Random? random, this.latency = const Duration(milliseconds: 120)}) : _rng = random ?? Random(42);

  final Random _rng;
  final Duration latency;
  final _phase = StreamController<ConnectionPhase>.broadcast();
  final _events = StreamController<WatchEvent>.broadcast();

  bool _connected = false;
  int _battery = 78;
  final List<Alarm> _alarms = [const Alarm(id: 1, hour: 6, minute: 30, repeatMask: 0x1F, label: 'Trabajo')];
  List<WorldClock> _clocks = const [WorldClock('ny', 'Nueva York', 'America/New_York')];
  final List<InstalledApp> _apps = [
    const InstalledApp('com.xiaomi.weather', 'Clima', '1.0', InstallableKind.quickApp, removable: false),
    const InstalledApp('face.default.1', 'Esfera clásica', '1.0', InstallableKind.watchface, removable: false),
  ];
  WatchSettings _settings = const WatchSettings(
    use24h: false,
    language: 'es_MX',
    stepGoal: 8000,
    calorieGoal: 400,
    heartRateMonitoring: true,
    heartRateIntervalMin: 10,
    spo2Monitoring: true,
    stressMonitoring: true,
    alwaysOnDisplay: false,
    wristLift: true,
    sedentaryReminder: true,
  );

  /// What the watch has received, for tests and the simulator screen.
  final List<WatchNotification> shownNotifications = [];
  final List<IncomingCall> shownCalls = [];
  final List<WeatherReport> weatherSent = [];
  final List<MediaInfo> mediaSent = [];
  final List<String> nudges = [];
  List<CalendarEntry> calendar = const [];
  List<WatchContact> contacts = const [];
  bool findingWatch = false;
  DateTime? lastTimeSync;

  bool get isConnected => _connected;

  Future<void> _delay() => Future<void>.delayed(latency);

  void _requireConnected() {
    if (!_connected) throw const WatchException('El reloj no está conectado');
  }

  /// Lets tests and the simulator screen inject events "from the watch".
  void emit(WatchEvent e) => _events.add(e);

  @override
  Stream<ConnectionPhase> get phase => _phase.stream;
  @override
  Stream<WatchEvent> get events => _events.stream;

  @override
  Future<void> connect() async {
    _phase.add(ConnectionPhase.connecting);
    await _delay();
    _phase.add(ConnectionPhase.authenticating);
    await _delay();
    _connected = true;
    _phase.add(ConnectionPhase.ready);
  }

  @override
  Future<void> disconnect() async {
    _connected = false;
    _phase.add(ConnectionPhase.idle);
  }

  @override
  Future<DeviceInfo> deviceInfo() async {
    _requireConnected();
    await _delay();
    return const DeviceInfo(
      model: 'Redmi Watch 6 (simulado)',
      firmware: '3.0.0.0',
      serial: 'SIM0001',
      mac: 'AA:BB:CC:DD:EE:FF',
    );
  }

  @override
  Future<BatteryState> battery() async {
    _requireConnected();
    await _delay();
    return BatteryState(_battery);
  }

  /// Drains the simulated battery a little and reports it.
  void tickBattery() {
    _battery = max(0, _battery - 1);
    _events.add(BatteryChanged(BatteryState(_battery)));
  }

  @override
  Future<void> syncTime(DateTime now, String timeZone) async {
    _requireConnected();
    lastTimeSync = now;
  }

  @override
  Future<void> showNotification(WatchNotification n) async {
    _requireConnected();
    shownNotifications.add(n);
  }

  @override
  Future<void> removeNotification(int id) async {
    _requireConnected();
    shownNotifications.removeWhere((n) => n.id == id);
  }

  @override
  Future<void> showCall(IncomingCall call) async {
    _requireConnected();
    shownCalls.add(call);
  }

  @override
  Future<void> findWatch(bool start) async {
    _requireConnected();
    findingWatch = start;
  }

  @override
  Future<List<Alarm>> alarms() async {
    _requireConnected();
    await _delay();
    return List.unmodifiable(_alarms);
  }

  @override
  Future<void> saveAlarm(Alarm alarm) async {
    _requireConnected();
    final i = _alarms.indexWhere((a) => a.id == alarm.id);
    if (i >= 0) {
      _alarms[i] = alarm;
    } else {
      if (_alarms.length >= 10) throw const WatchException('El reloj admite hasta 10 alarmas');
      _alarms.add(alarm);
    }
  }

  @override
  Future<void> deleteAlarm(int id) async {
    _requireConnected();
    _alarms.removeWhere((a) => a.id == id);
  }

  final _reminders = <WatchReminder>[];

  @override
  Future<List<WatchReminder>> reminders() async {
    _requireConnected();
    return List.unmodifiable(_reminders);
  }

  @override
  Future<void> saveReminder(WatchReminder r) async {
    _requireConnected();
    final i = _reminders.indexWhere((x) => x.id == r.id);
    if (r.id != 0 && i >= 0) {
      _reminders[i] = r;
    } else {
      if (_reminders.length >= 10) throw const WatchException('El reloj admite hasta 10 recordatorios');
      final id = _reminders.fold(0, (m, x) => x.id > m ? x.id : m) + 1;
      _reminders.add(WatchReminder(id: id, title: r.title, when: r.when, repeat: r.repeat));
    }
  }

  @override
  Future<void> deleteReminder(int id) async {
    _requireConnected();
    _reminders.removeWhere((r) => r.id == id);
  }

  @override
  Future<List<WorldClock>> worldClocks() async {
    _requireConnected();
    return _clocks;
  }

  @override
  Future<void> setWorldClocks(List<WorldClock> clocks) async {
    _requireConnected();
    _clocks = List.unmodifiable(clocks);
  }

  @override
  Future<void> sendWeather(WeatherReport report) async {
    _requireConnected();
    weatherSent.add(report);
  }

  @override
  Future<void> sendMedia(MediaInfo info) async {
    _requireConnected();
    mediaSent.add(info);
  }

  @override
  Future<HealthBatch> fetchHealth({DateTime? since}) async {
    _requireConnected();
    await _delay();
    final end = DateTime.now();
    final start = since ?? end.subtract(const Duration(days: 1));
    final samples = <ActivitySample>[];
    for (var t = start; t.isBefore(end); t = t.add(const Duration(minutes: 1))) {
      final h = t.hour;
      final active = h >= 8 && h <= 21;
      samples.add(
        ActivitySample(
          time: t,
          steps: active ? _rng.nextInt(40) : 0,
          heartRate: (active ? 70 : 55) + _rng.nextInt(20),
          spo2: t.minute == 0 ? 95 + _rng.nextInt(4) : null,
          stress: t.minute % 30 == 0 ? 20 + _rng.nextInt(40) : null,
          calories: active ? _rng.nextDouble() * 2 : 0.8,
        ),
      );
    }
    final night = DateTime(end.year, end.month, end.day).subtract(const Duration(hours: 1));
    final sleep = <SleepSegment>[];
    var cursor = night;
    const stages = [SleepStage.light, SleepStage.deep, SleepStage.light, SleepStage.rem, SleepStage.awake];
    for (var i = 0; i < 25; i++) {
      final len = Duration(minutes: 10 + _rng.nextInt(30));
      sleep.add(SleepSegment(cursor, cursor.add(len), stages[i % stages.length]));
      cursor = cursor.add(len);
    }
    return HealthBatch(samples: samples, sleep: sleep);
  }

  @override
  Future<List<InstalledApp>> installedApps() async {
    _requireConnected();
    await _delay();
    return List.unmodifiable(_apps);
  }

  @override
  Stream<InstallProgress> install(Uint8List file, InstallableKind kind, {String? fileName}) async* {
    _requireConnected();
    if (file.isEmpty) throw const WatchException('El archivo está vacío');
    const chunk = 4096;
    for (var sent = 0; sent < file.length; sent += chunk) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
      yield InstallProgress(min(sent + chunk, file.length), file.length, 'Enviando');
    }
    final name = fileName ?? 'app';
    _apps.add(InstalledApp('sim.${name.toLowerCase()}', name, '1.0', kind));
    yield InstallProgress(file.length, file.length, 'Instalado');
  }

  @override
  Future<void> uninstall(String packageName) async {
    _requireConnected();
    final app = _apps.where((a) => a.packageName == packageName).firstOrNull;
    if (app == null) throw WatchException('No está instalada: $packageName');
    if (!app.removable) throw const WatchException('Esa app viene con el reloj y no se puede quitar');
    _apps.remove(app);
  }

  @override
  Future<void> setActiveWatchface(String packageName) async => _requireConnected();

  @override
  Future<void> setCalendar(List<CalendarEntry> events) async {
    _requireConnected();
    calendar = List.unmodifiable(events);
  }

  @override
  Future<void> setContacts(List<WatchContact> contacts) async {
    _requireConnected();
    if (contacts.length > 10) throw const WatchException('El reloj guarda hasta 10 contactos favoritos');
    this.contacts = List.unmodifiable(contacts);
  }

  @override
  Future<WatchSettings> settings() async {
    _requireConnected();
    return _settings;
  }

  @override
  Future<void> updateSettings(WatchSettings changes) async {
    _requireConnected();
    _settings = _settings.merge(changes);
  }

  @override
  Future<void> nudge(String title, String body) async {
    _requireConnected();
    nudges.add('$title: $body');
  }

  List<String> cannedReplies = const [];
  final appMessages = <(String, Uint8List)>[];
  bool dnd = false;

  @override
  Future<void> setCannedReplies(List<String> replies) async {
    _requireConnected();
    cannedReplies = List.of(replies);
  }

  @override
  Future<void> sendAppMessage(String packageName, Uint8List payload, {bool open = false}) async {
    _requireConnected();
    appMessages.add((packageName, payload));
  }

  @override
  Future<void> setDnd(bool on) async {
    _requireConnected();
    dnd = on;
  }
}
