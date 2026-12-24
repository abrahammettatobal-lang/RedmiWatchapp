// SPDX-License-Identifier: AGPL-3.0-or-later
// The real Redmi Watch 6: WatchApi on top of XiaomiLink and the services.
// Structure follows Gadgetbridge's XiaomiSupport (AGPL-3.0), see NOTICE.

import 'dart:async';
import 'dart:typed_data';

import '../domain/models.dart';
import '../services/watch_api.dart';
import 'log/packet_log.dart';
import 'protocol/gen/xiaomi.pb.dart';
import 'protocol/xiaomi_link.dart';
import 'services/base.dart';
import 'services/calendar_contacts_service.dart';
import 'services/health_service.dart';
import 'services/install_service.dart';
import 'services/music_service.dart';
import 'services/notification_service.dart';
import 'services/schedule_service.dart';
import 'services/system_service.dart';
import 'services/weather_service.dart';
import 'transport/transport.dart';

class XiaomiWatch implements WatchApi {
  XiaomiWatch({
    required this.transport,
    required this.deviceId,
    required Uint8List secretKey,
    PhoneIdentity identity = const PhoneIdentity(),
    PacketLog? log,
    this.keepHealthOnWatch = false,
    void Function(String fileName, Uint8List data)? onRawHealthFile,
    this.connectTransport = true,
  }) : link = XiaomiLink(transport, secretKey, identity: identity, log: log) {
    system = SystemService(link, _events);
    notifications = NotificationService(link, _events);
    schedule = ScheduleService(link, _events);
    weather = WeatherService(link, _events);
    music = MusicService(link, _events);
    calendar = CalendarService(link, _events);
    phonebook = PhonebookService(link, _events);
    upload = DataUploadService(link, _events);
    rpk = RpkService(link, _events, upload);
    watchfaces = WatchfaceService(link, _events, upload);
    health = HealthService(
      link,
      _events,
      keepOnWatch: keepHealthOnWatch,
      onRawFile: onRawHealthFile == null ? null : (id, data) => onRawHealthFile(id.fileName, data),
    );
    _services = [system, notifications, schedule, weather, music, calendar, phonebook, upload, rpk, watchfaces, health];
    _cmdSub = link.commands.listen(_route);
    _stateSub = link.states.listen(_onLinkState);
  }

  final WatchTransport transport;
  final String deviceId;
  final XiaomiLink link;
  final bool keepHealthOnWatch;

  /// False when the transport is already connected (tests, hand-off).
  final bool connectTransport;

  final _events = StreamController<WatchEvent>.broadcast();
  final _phase = StreamController<ConnectionPhase>.broadcast();
  late final SystemService system;
  late final NotificationService notifications;
  late final ScheduleService schedule;
  late final WeatherService weather;
  late final MusicService music;
  late final CalendarService calendar;
  late final PhonebookService phonebook;
  late final DataUploadService upload;
  late final RpkService rpk;
  late final WatchfaceService watchfaces;
  late final HealthService health;
  late final List<WatchService> _services;
  late final StreamSubscription<Command> _cmdSub;
  late final StreamSubscription<LinkState> _stateSub;

  bool use24h = true;
  String timeZone = 'America/Mexico_City';

  /// The phone's offset from UTC in minutes, as the platform reports it.
  int? utcOffsetMinutes;

  /// Minutes the user moved the watch's time by hand; kept by the app.
  int clockCorrectionMinutes = 0;
  void Function(int minutes)? onClockCorrectionChanged;

  /// Asks the phone for its zone id and offset just before a clock is sent.
  Future<({String zone, int? offsetMinutes})> Function()? phoneZone;
  HealthSettings get healthSettings => health.settings;
  WatchSettings _settings = const WatchSettings();

  /// Who wears the watch; sent on every connection and kept by the app.
  /// Null until the user fills it in, so the watch keeps what it has.
  UserProfile? profile;

  /// Called after [updateSettings] changes [profile], so the app can keep it.
  void Function(UserProfile p)? onProfileChanged;
  List<WorldClock> _clocks = const [];
  final _faceIds = <String>{};

  @override
  Stream<ConnectionPhase> get phase => _phase.stream;
  @override
  Stream<WatchEvent> get events => _events.stream;

  bool get isReady => link.state == LinkState.ready;

  void _route(Command c) {
    for (final s in _services) {
      if (s.commandType == c.type) {
        try {
          s.handle(c);
        } catch (e) {
          link.log.error('Error al procesar ${c.type}/${c.subtype}: $e');
        }
      }
    }
  }

  void _onLinkState(LinkState s) {
    final p = switch (s) {
      LinkState.idle || LinkState.closed => ConnectionPhase.idle,
      LinkState.waitingVersion || LinkState.startingSession => ConnectionPhase.connecting,
      LinkState.authenticating => ConnectionPhase.authenticating,
      LinkState.ready => ConnectionPhase.ready,
      LinkState.failed => ConnectionPhase.failed,
    };
    if (p == ConnectionPhase.idle || p == ConnectionPhase.failed) {
      health.forgetLive();
      health.abortFetch();
    }
    if (!_phase.isClosed) _phase.add(p);
  }

  void _addPhase(ConnectionPhase p) {
    if (!_phase.isClosed) _phase.add(p);
  }

  void _requireReady() {
    if (!isReady) throw const WatchException('El reloj no está conectado.');
  }

  @override
  Future<void> connect() async {
    if (connectTransport) {
      _addPhase(ConnectionPhase.connecting);
      try {
        await transport.connect(deviceId);
      } catch (e) {
        _addPhase(ConnectionPhase.failed);
        final detail = e is TransportException ? e.message : '$e';
        link.log.error('Bluetooth: $detail');
        throw WatchException(
          'No pude abrir la conexión Bluetooth con el reloj. $detail\n\n'
          'Si Mi Fitness u otra app está conectada al reloj, ciérrala (Forzar detención) y toca Reintentar: '
          'el reloj acepta una sola app a la vez.',
          e,
        );
      }
    }
    try {
      await link.open().timeout(const Duration(seconds: 30));
    } on AuthFailed catch (e) {
      throw WatchException(e.message, e);
    } on TimeoutException catch (e) {
      await link.close();
      _addPhase(ConnectionPhase.failed);
      throw WatchException('El reloj no terminó el saludo a tiempo.', e);
    }
    // Like Gadgetbridge: the clock goes first, before the services start.
    await _refreshZone();
    _sendClock(DateTime.now());
    for (final s in _services) {
      s.initialize();
    }
    if (profile case final p?) health.setUserInfo(p);
  }

  @override
  Future<void> disconnect() async {
    system.dispose();
    rpk.dispose();
    health.forgetLive();
    await link.close();
    if (connectTransport) await transport.disconnect();
  }

  Future<void> dispose() async {
    await disconnect();
    health.dispose();
    await _cmdSub.cancel();
    await _stateSub.cancel();
    await link.dispose();
    await _events.close();
    await _phase.close();
  }

  @override
  Future<DeviceInfo> deviceInfo() {
    _requireReady();
    return system.deviceInfo();
  }

  @override
  Future<BatteryState> battery() {
    _requireReady();
    return system.battery();
  }

  @override
  Future<void> syncTime(DateTime now, String timeZone) async {
    _requireReady();
    this.timeZone = timeZone;
    await _refreshZone();
    _sendClock(now);
  }

  void _sendClock(DateTime now) => system.setTime(
    now,
    timeZone,
    use24h: use24h,
    offsetMinutes: utcOffsetMinutes,
    correctionMinutes: clockCorrectionMinutes,
  );

  Future<void> _refreshZone() async {
    final f = phoneZone;
    if (f == null) return;
    try {
      final z = await f();
      timeZone = z.zone;
      utcOffsetMinutes = z.offsetMinutes;
    } on Object catch (e) {
      link.log.error('No pude leer la zona horaria del teléfono: $e');
    }
  }

  @override
  Future<void> showNotification(WatchNotification n) async {
    _requireReady();
    notifications.show(n);
  }

  @override
  Future<void> removeNotification(int id) async {
    _requireReady();
    notifications.remove(id);
  }

  @override
  Future<void> showCall(IncomingCall call) async {
    _requireReady();
    notifications.showCall(call);
  }

  @override
  Future<void> findWatch(bool start) async {
    _requireReady();
    system.findWatch(start);
  }

  @override
  Future<List<Alarm>> alarms() {
    _requireReady();
    return schedule.alarms();
  }

  @override
  Future<void> saveAlarm(Alarm alarm) async {
    _requireReady();
    await schedule.save(alarm);
  }

  @override
  Future<void> deleteAlarm(int id) async {
    _requireReady();
    await schedule.delete([id]);
  }

  @override
  Future<List<WatchReminder>> reminders() {
    _requireReady();
    return schedule.reminders();
  }

  @override
  Future<void> saveReminder(WatchReminder reminder) async {
    _requireReady();
    await schedule.saveReminder(reminder);
  }

  @override
  Future<void> deleteReminder(int id) async {
    _requireReady();
    await schedule.deleteReminders([id]);
  }

  @override
  Future<List<WorldClock>> worldClocks() async {
    _requireReady();
    final codes = await schedule.worldClockCodes();
    final byCode = {for (final e in ScheduleService.knownWorldClockCodes.entries) e.value: e.key};
    return [
      for (final c in codes)
        _clocks.firstWhere(
          (w) => ScheduleService.knownWorldClockCodes[w.timeZone] == c,
          orElse: () => WorldClock(c, byCode[c] ?? 'Ciudad $c', byCode[c] ?? ''),
        ),
    ];
  }

  /// Time zones whose watch city code is known. Xiaomi uses its own city
  /// codes and only a few have been identified so far.
  static Set<String> get supportedWorldClockZones => ScheduleService.knownWorldClockCodes.keys.toSet();

  @override
  Future<void> setWorldClocks(List<WorldClock> clocks) async {
    _requireReady();
    final unknown = clocks.where((c) => !supportedWorldClockZones.contains(c.timeZone)).toList();
    if (unknown.isNotEmpty) {
      throw WatchException(
        'El reloj no reconoce estas zonas todavía: ${unknown.map((c) => c.label).join(', ')}. '
        'Solo se conocen los códigos de ${supportedWorldClockZones.join(' y ')}.',
      );
    }
    _clocks = clocks;
    schedule.setWorldClockCodes([for (final c in clocks) ScheduleService.knownWorldClockCodes[c.timeZone]!]);
  }

  @override
  Future<void> sendWeather(WeatherReport report) async {
    _requireReady();
    weather.sendReport(report);
  }

  @override
  Future<void> sendMedia(MediaInfo info) async {
    _requireReady();
    music.sendInfo(info);
  }

  @override
  Future<HealthBatch> fetchHealth({DateTime? since}) {
    _requireReady();
    // The watch keeps track of what it already sent, so [since] only filters.
    return health.fetch().then(
      (b) => since == null
          ? b
          : HealthBatch(
              samples: b.samples.where((s) => !s.time.isBefore(since)).toList(),
              sleep: b.sleep.where((s) => !s.end.isBefore(since)).toList(),
              workouts: b.workouts.where((w) => !w.end.isBefore(since)).toList(),
              totals: b.totals,
            ),
    );
  }

  @override
  Future<List<InstalledApp>> installedApps() async {
    _requireReady();
    final apps = await rpk.list();
    final faces = await watchfaces.list();
    _faceIds
      ..clear()
      ..addAll(faces.map((f) => f.packageName));
    return [...faces, ...apps];
  }

  @override
  Stream<InstallProgress> install(Uint8List file, InstallableKind kind, {String? fileName}) {
    if (!isReady) return Stream.error(const WatchException('El reloj no está conectado.'));
    final InspectedFile f;
    try {
      f = FileInspector.inspect(file, fileName: fileName);
    } on InvalidInstallFile catch (e) {
      return Stream.error(WatchException(e.message, e));
    }
    if (f.kind != kind) {
      return Stream.error(
        WatchException(
          kind == InstallableKind.watchface
              ? 'Ese archivo es una app (.rpk), no una carátula.'
              : 'Ese archivo es una carátula, no una app (.rpk).',
        ),
      );
    }
    return switch (f.kind) {
      InstallableKind.quickApp => rpk.install(f),
      InstallableKind.watchface => watchfaces.install(f),
      InstallableKind.firmware => Stream.error(
        const WatchException('Instalar firmware está desactivado por seguridad.'),
      ),
    };
  }

  @override
  Future<void> uninstall(String packageName) async {
    _requireReady();
    if (_faceIds.contains(packageName)) {
      try {
        watchfaces.delete(packageName);
      } on StateError catch (e) {
        throw WatchException(e.message, e);
      }
    } else {
      rpk.delete(packageName);
    }
  }

  @override
  Future<void> setActiveWatchface(String packageName) async {
    _requireReady();
    watchfaces.setActive(packageName);
  }

  @override
  Future<void> setCalendar(List<CalendarEntry> events) async {
    _requireReady();
    calendar.sync(events);
  }

  @override
  Future<void> setContacts(List<WatchContact> contacts) async {
    _requireReady();
    phonebook.setContacts(contacts);
  }

  /// Settings this app can change on the Redmi Watch 6 today.
  static const supportedSettings = {
    'use24h',
    'language',
    'heartRateMonitoring',
    'heartRateIntervalMin',
    'spo2Monitoring',
    'stressMonitoring',
  };

  @override
  Future<WatchSettings> settings() async {
    final h = healthSettings;
    return _settings.merge(
      WatchSettings(
        use24h: use24h,
        stepGoal: profile?.stepGoal,
        calorieGoal: profile?.calorieGoal,
        heartRateMonitoring: h.heartRateIntervalMinutes > 0 || h.heartRateSmart,
        heartRateIntervalMin: h.heartRateIntervalMinutes,
        spo2Monitoring: h.spo2AllDay,
        stressMonitoring: h.stressAllDay,
        sedentaryReminder: h.standingReminder,
        heartRateHighAlert: h.heartRateHighAlert,
        heartRateLowAlert: h.heartRateLowAlert,
        spo2LowAlert: h.spo2LowAlert,
        sleepHeartRate: h.sleepDetectionWithHeartRate,
        relaxReminder: h.relaxReminder,
        sedentaryStartMin: h.standingStartMin,
        sedentaryEndMin: h.standingEndMin,
        goalNotification: h.goalNotification,
        profile: profile,
        sleepModeScheduled: schedule.sleepModeScheduled,
        sleepStartMin: schedule.sleepStartMin,
        sleepEndMin: schedule.sleepEndMin,
        screenOnNotifications: notifications.screenOn,
        clockCorrectionMin: clockCorrectionMinutes,
      ),
    );
  }

  /// The health settings after [c], or the same ones when [c] touches none.
  static HealthSettings mergeHealth(HealthSettings h, WatchSettings c) {
    // An interval of 0 while monitoring is on means "automatic".
    final smart = c.heartRateMonitoring == false
        ? false
        : c.heartRateIntervalMin == null
        ? null
        : c.heartRateIntervalMin == 0;
    final interval = c.heartRateMonitoring == false
        ? 0
        : (c.heartRateIntervalMin ??
              (c.heartRateMonitoring == true && h.heartRateIntervalMinutes == 0 && !h.heartRateSmart
                  ? 10
                  : h.heartRateIntervalMinutes));
    return h.copyWith(
      heartRateIntervalMinutes: interval,
      heartRateSmart: smart,
      sleepDetectionWithHeartRate: c.sleepHeartRate,
      heartRateHighAlert: c.heartRateHighAlert,
      heartRateLowAlert: c.heartRateLowAlert,
      spo2AllDay: c.spo2Monitoring,
      spo2LowAlert: c.spo2LowAlert,
      stressAllDay: c.stressMonitoring,
      relaxReminder: c.relaxReminder,
      standingReminder: c.sedentaryReminder,
      standingStartMin: c.sedentaryStartMin,
      standingEndMin: c.sedentaryEndMin,
      goalNotification: c.goalNotification,
    );
  }

  @override
  Future<void> updateSettings(WatchSettings c) async {
    _requireReady();
    _settings = _settings.merge(c);
    if (c.use24h != null) {
      use24h = c.use24h!;
      _sendClock(DateTime.now());
    }
    if (c.language != null) system.setLanguage(c.language!);
    health.applySettings(mergeHealth(healthSettings, c));
    if (c.sleepModeScheduled != null || c.sleepStartMin != null || c.sleepEndMin != null) {
      schedule.setSleepMode(enabled: c.sleepModeScheduled, startMin: c.sleepStartMin, endMin: c.sleepEndMin);
    }
    if (c.screenOnNotifications != null) notifications.setScreenOnForNotifications(c.screenOnNotifications!);
    if (c.clockCorrectionMin case final fix?) {
      clockCorrectionMinutes = fix;
      onClockCorrectionChanged?.call(fix);
      await _refreshZone();
      _sendClock(DateTime.now());
    }
    var p = c.profile ?? profile ?? const UserProfile();
    if (c.stepGoal != null || c.calorieGoal != null) {
      p = p.copyWith(stepGoal: c.stepGoal, calorieGoal: c.calorieGoal);
    }
    if (c.profile != null || c.stepGoal != null || c.calorieGoal != null) {
      profile = p;
      health.setUserInfo(p);
      onProfileChanged?.call(p);
    }
  }

  @override
  Future<void> nudge(String title, String body) async {
    _requireReady();
    notifications.show(
      WatchNotification(
        id: 0x4D000000 | (DateTime.now().millisecondsSinceEpoch & 0xffffff),
        appId: 'dev.zinarix.watch',
        appName: 'Zinarix Watch',
        title: title,
        body: body,
        when: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> setCannedReplies(List<String> replies) async {
    _requireReady();
    notifications.setCannedReplies(replies);
  }

  @override
  Future<void> sendAppMessage(String packageName, Uint8List payload, {bool open = false}) async {
    _requireReady();
    rpk.sendMessage(packageName, payload, open: open);
  }

  @override
  Future<void> setDnd(bool on) async {
    _requireReady();
    system.setWatchDnd(on);
  }
}
