// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge's XiaomiHealthService and XiaomiActivityFileFetcher
// (AGPL-3.0), see NOTICE.

import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';

import '../../domain/models.dart';
import '../health/activity_file_id.dart';
import '../health/activity_parsers.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_common.pb.dart';
import '../protocol/gen/xiaomi/wear_fitness.pb.dart';
import '../../services/watch_api.dart' show WatchException;
import '../protocol/xiaomi_link.dart';
import 'base.dart';

/// Health settings the app can change. They start from what the watch
/// reports when it connects.
class HealthSettings {
  const HealthSettings({
    this.heartRateIntervalMinutes = 10,
    this.heartRateSmart = false,
    this.sleepDetectionWithHeartRate = true,
    this.heartRateHighAlert = 0,
    this.heartRateLowAlert = 0,
    this.spo2AllDay = false,
    this.spo2LowAlert = 0,
    this.stressAllDay = true,
    this.relaxReminder = false,
    this.standingReminder = false,
    this.standingStartMin = 8 * 60,
    this.standingEndMin = 22 * 60,
    this.goalNotification = false,
  });

  /// 0 turns continuous heart rate off.
  final int heartRateIntervalMinutes;
  final bool heartRateSmart;
  final bool sleepDetectionWithHeartRate;

  /// Beats per minute that set off an alert; 0 means off.
  final int heartRateHighAlert;
  final int heartRateLowAlert;
  final bool spo2AllDay;

  /// Percent that sets off an alert; 0 means off.
  final int spo2LowAlert;
  final bool stressAllDay;
  final bool relaxReminder;

  /// The watch asks to stand up after an hour sitting, between these times
  /// (minutes after midnight).
  final bool standingReminder;
  final int standingStartMin;
  final int standingEndMin;

  /// The watch celebrates when a daily goal is reached.
  final bool goalNotification;

  HealthSettings copyWith({
    int? heartRateIntervalMinutes,
    bool? heartRateSmart,
    bool? sleepDetectionWithHeartRate,
    int? heartRateHighAlert,
    int? heartRateLowAlert,
    bool? spo2AllDay,
    int? spo2LowAlert,
    bool? stressAllDay,
    bool? relaxReminder,
    bool? standingReminder,
    int? standingStartMin,
    int? standingEndMin,
    bool? goalNotification,
  }) => HealthSettings(
    heartRateIntervalMinutes: heartRateIntervalMinutes ?? this.heartRateIntervalMinutes,
    heartRateSmart: heartRateSmart ?? this.heartRateSmart,
    sleepDetectionWithHeartRate: sleepDetectionWithHeartRate ?? this.sleepDetectionWithHeartRate,
    heartRateHighAlert: heartRateHighAlert ?? this.heartRateHighAlert,
    heartRateLowAlert: heartRateLowAlert ?? this.heartRateLowAlert,
    spo2AllDay: spo2AllDay ?? this.spo2AllDay,
    spo2LowAlert: spo2LowAlert ?? this.spo2LowAlert,
    stressAllDay: stressAllDay ?? this.stressAllDay,
    relaxReminder: relaxReminder ?? this.relaxReminder,
    standingReminder: standingReminder ?? this.standingReminder,
    standingStartMin: standingStartMin ?? this.standingStartMin,
    standingEndMin: standingEndMin ?? this.standingEndMin,
    goalNotification: goalNotification ?? this.goalNotification,
  );

  bool _sameHeartRate(HealthSettings o) =>
      o.heartRateIntervalMinutes == heartRateIntervalMinutes &&
      o.heartRateSmart == heartRateSmart &&
      o.sleepDetectionWithHeartRate == sleepDetectionWithHeartRate &&
      o.heartRateHighAlert == heartRateHighAlert &&
      o.heartRateLowAlert == heartRateLowAlert;
  bool _sameSpo2(HealthSettings o) => o.spo2AllDay == spo2AllDay && o.spo2LowAlert == spo2LowAlert;
  bool _sameStress(HealthSettings o) => o.stressAllDay == stressAllDay && o.relaxReminder == relaxReminder;
  bool _sameStanding(HealthSettings o) =>
      o.standingReminder == standingReminder &&
      o.standingStartMin == standingStartMin &&
      o.standingEndMin == standingEndMin;
}

class HealthService extends WatchService {
  HealthService(
    super.link,
    super.events, {
    this.keepOnWatch = false,
    this.onRawFile,
    this.fileTimeout = const Duration(seconds: 5),
    this.liveRetry = const Duration(seconds: 60),
  }) {
    _chunkSub = link.activityChunks.listen(addChunk);
  }

  static const cmdUserInfo = 0;
  static const cmdFetchToday = 1;
  static const cmdFetchPast = 2;
  static const cmdFetchRequest = 3;
  static const cmdFetchAck = 5;
  static const cmdSpo2Get = 8;
  static const cmdSpo2Set = 9;
  static const cmdHeartRateGet = 10;
  static const cmdHeartRateSet = 11;
  static const cmdStandingGet = 12;
  static const cmdStandingSet = 13;
  static const cmdStressGet = 14;
  static const cmdStressSet = 15;
  static const cmdGoalNotificationGet = 21;
  static const cmdGoalNotificationSet = 22;
  static const cmdLiveStart = 45;
  static const cmdLiveStop = 46;
  static const cmdLiveEvent = 47;

  @override
  int get commandType => CommandType.health;

  /// When false (the default, as in Gadgetbridge) each file is acknowledged
  /// once it arrives intact, which lets the watch delete it.
  final bool keepOnWatch;

  /// Called with each intact file before it is acknowledged, so the app can
  /// keep the raw bytes and re-parse them later.
  final void Function(ActivityFileId id, Uint8List data)? onRawFile;
  final Duration fileTimeout;

  /// How often to ask again for live totals while none arrive.
  final Duration liveRetry;

  late final StreamSubscription<Uint8List> _chunkSub;
  final _queue = SplayTreeSet<ActivityFileId>();
  final _buffer = BytesBuilder();
  Timer? _timeout;
  bool _awaitingPast = false;
  ActivityFileId? _current;
  Completer<HealthBatch>? _done;
  final _samples = <ActivitySample>[];
  final _sleep = <SleepSegment>[];
  final _totals = <String, DailyTotals>{};
  final _workouts = <WorkoutPart>[];
  int filesReceived = 0;
  int filesSkipped = 0;
  SpO2? _lastSpo2;
  HeartRate? _lastHeartRate;
  StandingReminder? _lastStanding;

  /// What the watch reported, with the app's changes on top.
  HealthSettings settings = const HealthSettings();

  /// Called when the watch reports its settings.
  void Function()? onSettings;
  int? _lastLiveSteps;
  int? _lastLiveCalories;
  Timer? _liveTimer;
  DateTime? _liveAskedAt;
  DateTime? _lastLiveAt;
  int _liveRetries = 0;

  void _reported(HealthSettings s) {
    settings = s;
    onSettings?.call();
  }

  void dispose() {
    _timeout?.cancel();
    _liveTimer?.cancel();
    _chunkSub.cancel();
    abortFetch();
  }

  /// The watch went away: a fetch in progress ends with an error instead of
  /// waiting forever.
  void abortFetch() {
    _timeout?.cancel();
    final c = _done;
    _done = null;
    _queue.clear();
    _current = null;
    _buffer.clear();
    if (c != null && !c.isCompleted) c.completeError(const WatchException('Se cortó la conexión con el reloj.'));
  }

  bool get fetching => _done != null;

  /// Fetches everything the watch has recorded since the last fetch.
  Future<HealthBatch> fetch() {
    if (_done != null) return _done!.future;
    final c = _done = Completer<HealthBatch>();
    _samples.clear();
    _sleep.clear();
    _totals.clear();
    _workouts.clear();
    filesReceived = 0;
    filesSkipped = 0;
    _awaitingPast = true;
    send(cmdFetchToday, (cmd) => cmd.health = Health(activitySyncRequestToday: ActivitySyncRequestToday(unknown1: 0)));
    _armTimeout(); // in case the watch never answers
    return c.future;
  }

  void _armTimeout() {
    _timeout?.cancel();
    _timeout = Timer(fileTimeout, () {
      _awaitingPast = false;
      _next();
    });
  }

  void _next() {
    _timeout?.cancel();
    _buffer.clear();
    if (_queue.isEmpty) {
      _current = null;
      if (_awaitingPast) {
        return;
      }
      _complete();
      return;
    }
    final id = _queue.first;
    _queue.remove(id);
    _current = id;
    _armTimeout();
    send(cmdFetchRequest, (cmd) => cmd.health = Health(activityRequestFileIds: id.toBytes()));
  }

  void _complete() {
    final c = _done;
    _done = null;
    c?.complete(
      HealthBatch(
        samples: List.of(_samples)..sort((a, b) => a.time.compareTo(b.time)),
        sleep: List.of(_sleep)..sort((a, b) => a.start.compareTo(b.start)),
        workouts: mergeWorkouts(_workouts),
        totals: _totals.values.toList()..sort((a, b) => a.day.compareTo(b.day)),
      ),
    );
    if (c != null) emit(const HealthDataAvailable());
  }

  /// One chunk from the activity channel: u16 total, u16 index (1-based), data.
  void addChunk(Uint8List chunk) {
    if (chunk.length < 4) return;
    _timeout?.cancel();
    final d = ByteData.sublistView(chunk);
    final total = d.getUint16(0, Endian.little);
    final num = d.getUint16(2, Endian.little);
    if (num == 1) _buffer.clear();
    _buffer.add(Uint8List.sublistView(chunk, 4));
    if (num != total) {
      _armTimeout();
      return;
    }
    final data = _buffer.takeBytes();
    _handleFile(data);
    _next();
  }

  void _handleFile(Uint8List data) {
    if (data.length < 13) {
      // The watch sends these for files it has not filled yet.
      final id = data.length >= 7 ? _describe(ActivityFileId.fromBytes(data)) : '?';
      link.log.info('Archivo de salud vacío $id (${data.length} bytes: ${_hex(data)})');
      filesSkipped++;
      return;
    }
    if (!activityCrcValid(data)) {
      link.log.error('Archivo de salud dañado ${_describe(ActivityFileId.fromBytes(data))} (${data.length} bytes)');
      filesSkipped++;
      return;
    }
    final id = ActivityFileId.fromBytes(data);
    filesReceived++;
    onRawFile?.call(id, data);
    if (!keepOnWatch) {
      send(cmdFetchAck, (cmd) => cmd.health = Health(activitySyncAckFileIds: id.toBytes()));
    }
    try {
      final p = parseActivityFile(data);
      if (!p.understood) filesSkipped++;
      final steps = p.samples.fold<int>(0, (a, s) => a + s.steps);
      link.log.info(
        'Archivo de salud tipo ${id.typeCode}/${id.subtype}/${id.detailCode} v${id.version}: '
        '${p.understood ? '' : 'formato desconocido, '}${p.samples.length} minutos, $steps pasos, '
        'zona del reloj UTC${id.timezone < 0 ? '-' : '+'}${id.timezone.abs() * 15 ~/ 60}'
        '${id.timezone % 4 == 0 ? '' : ':${(id.timezone.abs() * 15 % 60).toString().padLeft(2, '0')}'}',
      );
      final t = p.totals;
      if (t != null) {
        _totals[t.key] = t;
        link.log.info(
          'Resumen del día ${t.key}: ${t.steps ?? '-'} pasos, ${t.calories ?? '-'} kcal '
          '(${t.activeCalories ?? '-'} activas), reposo ${t.restingHr ?? '-'} lpm',
        );
      }
      _samples.addAll(p.samples);
      _sleep.addAll(p.sleep);
      if (p.workout != null) _workouts.add(p.workout!);
    } catch (_) {
      filesSkipped++;
    }
  }

  /// File being fetched now, for the progress line.
  ActivityFileId? get current => _current;
  int get queued => _queue.length;

  // ------------------------------------------------------------- settings

  /// Sends the groups of [next] that differ from the current settings
  /// (all of them with [force]).
  void applySettings(HealthSettings next, {bool force = false}) {
    final old = settings;
    settings = next;
    final s = next;
    if (force || !old._sameHeartRate(s)) {
      final interval = s.heartRateIntervalMinutes;
      final hr = (_lastHeartRate?.deepCopy() ?? HeartRate(breathingScore: 2, unknown7: 1))
        ..disabled = interval == 0 && !s.heartRateSmart
        ..interval = s.heartRateSmart ? 0 : interval
        ..advancedMonitoring = AdvancedMonitoring(enabled: s.sleepDetectionWithHeartRate)
        ..alarmHighEnabled = s.heartRateHighAlert > 0
        ..alarmHighThreshold = s.heartRateHighAlert
        ..heartRateAlarmLow = HeartRateAlarmLow(
          alarmLowEnabled: s.heartRateLowAlert > 0,
          alarmLowThreshold: s.heartRateLowAlert,
        )
        ..unknown7 = 1;
      if (!hr.hasBreathingScore() || hr.breathingScore == 0) hr.breathingScore = 2;
      _lastHeartRate = hr;
      send(cmdHeartRateSet, (cmd) => cmd.health = Health(heartRate: hr));
    }
    if (force || !old._sameSpo2(s)) {
      final spo2 = (_lastSpo2?.deepCopy() ?? SpO2(allDayCapable: 1))
        ..mode = s.spo2AllDay ? Spo2Mode.SPO2_MODE_ALL_DAY : Spo2Mode.SPO2_MODE_OFF
        ..alarmLow = Spo2AlarmLow(alarmLowEnabled: s.spo2LowAlert > 0, alarmLowThreshold: s.spo2LowAlert);
      _lastSpo2 = spo2;
      send(cmdSpo2Set, (cmd) => cmd.health = Health(spo2: spo2));
    }
    if (force || !old._sameStress(s)) {
      send(
        cmdStressSet,
        (cmd) => cmd.health = Health(
          stress: Stress(
            allDayTracking: s.stressAllDay,
            relaxReminder: RelaxReminder(enabled: s.relaxReminder, unknown2: 0),
          ),
        ),
      );
    }
    if (force || !old._sameStanding(s)) {
      final st =
          (_lastStanding?.deepCopy() ?? StandingReminder(dnd: false, dndStart: _hm(12 * 60), dndEnd: _hm(14 * 60)))
            ..enabled = s.standingReminder
            ..start = _hm(s.standingStartMin)
            ..end = _hm(s.standingEndMin);
      _lastStanding = st;
      send(cmdStandingSet, (cmd) => cmd.health = Health(standingReminder: st));
    }
    if (force || old.goalNotification != s.goalNotification) {
      send(
        cmdGoalNotificationSet,
        (cmd) => cmd.health = Health(goalNotification: GoalNotification(enabled: s.goalNotification, unknown2: 1)),
      );
    }
  }

  static HourMinute _hm(int minutes) => HourMinute(hour: (minutes ~/ 60) % 24, minute: minutes % 60);
  static int _minutes(HourMinute t) => t.hour * 60 + t.minute;

  /// Sends who wears the watch and the daily goals.
  void setUserInfo(UserProfile p, {DateTime? now}) {
    final year = (now ?? DateTime.now()).year;
    send(
      cmdUserInfo,
      (cmd) => cmd.health = Health(
        userInfo: UserInfo(
          height: p.heightCm,
          weight: p.weightKg,
          birthday: p.birthYear * 10000 + 101,
          gender: p.female ? 2 : 1,
          maxHeartRate: p.maxHeartRate(year),
          goalCalories: p.calorieGoal,
          goalSteps: p.stepGoal,
          goalStanding: p.standingGoalHours,
          goalMoving: p.movingGoalMin,
        ),
      ),
    );
  }

  @override
  void initialize() {
    send(cmdSpo2Get);
    send(cmdHeartRateGet);
    send(cmdStressGet);
    send(cmdStandingGet);
    send(cmdGoalNotificationGet);
    // No live totals here: while they stream, the watch keeps its heart rate
    // sensor on and the battery drains. The app turns them on only while
    // its screen is open (WatchSession.setAppVisible).
  }

  /// Starts or stops the watch's stream of today's totals. While it is on and
  /// nothing arrives, it is asked for again every [liveRetry].
  void setLive(bool on) {
    _liveTimer?.cancel();
    _liveTimer = null;
    send(on ? cmdLiveStart : cmdLiveStop);
    if (!on) return;
    _liveAskedAt = DateTime.now();
    _liveTimer = Timer.periodic(liveRetry, (_) => _checkLive());
  }

  /// Stops asking for live totals, without telling the watch (it is gone).
  void forgetLive() {
    _liveTimer?.cancel();
    _liveTimer = null;
  }

  void _checkLive() {
    final now = DateTime.now();
    final last = _lastLiveAt;
    if (last != null && now.difference(last) < liveRetry * 1.5) return;
    _liveRetries++;
    if (_liveRetries <= 3) {
      final since = now.difference(last ?? _liveAskedAt ?? now).inSeconds;
      link.log.info('Salud en vivo: el reloj no ha mandado datos en $since s; se los pido otra vez');
    }
    send(cmdLiveStart);
  }

  @override
  void handle(Command cmd) {
    switch (cmd.subtype) {
      case cmdFetchToday:
      case cmdFetchPast:
        final ids = ActivityFileId.listFrom(cmd.health.activityRequestFileIds);
        link.log.info(
          'El reloj tiene ${ids.length} archivos de salud${cmd.subtype == cmdFetchToday ? ' de hoy' : ' anteriores'}'
          '${ids.isEmpty ? '' : ': ${ids.map(_describe).join(', ')}'}',
        );
        if (_done == null) return; // nobody asked
        _queue.addAll(ids);
        if (cmd.subtype == cmdFetchToday) {
          send(cmdFetchPast);
          if (_current == null) _queue.isNotEmpty ? _next() : _armTimeout();
        } else {
          _awaitingPast = false;
          if (_current == null) {
            _next();
          }
        }
      case cmdSpo2Get:
        if (!cmd.health.hasSpo2()) return;
        final o = _lastSpo2 = cmd.health.spo2;
        _reported(
          settings.copyWith(
            spo2AllDay: o.mode == Spo2Mode.SPO2_MODE_ALL_DAY,
            spo2LowAlert: o.alarmLow.alarmLowEnabled ? o.alarmLow.alarmLowThreshold : 0,
          ),
        );
      case cmdHeartRateGet:
        if (!cmd.health.hasHeartRate()) return;
        final hr = _lastHeartRate = cmd.health.heartRate;
        _reported(
          settings.copyWith(
            heartRateIntervalMinutes: hr.disabled ? 0 : hr.interval,
            heartRateSmart: !hr.disabled && hr.interval == 0,
            sleepDetectionWithHeartRate: hr.advancedMonitoring.enabled,
            heartRateHighAlert: hr.alarmHighEnabled ? hr.alarmHighThreshold : 0,
            heartRateLowAlert: hr.heartRateAlarmLow.alarmLowEnabled ? hr.heartRateAlarmLow.alarmLowThreshold : 0,
          ),
        );
      case cmdStressGet:
        if (!cmd.health.hasStress()) return;
        final st = cmd.health.stress;
        _reported(settings.copyWith(stressAllDay: st.allDayTracking, relaxReminder: st.relaxReminder.enabled));
      case cmdStandingGet:
        if (!cmd.health.hasStandingReminder()) return;
        final st = _lastStanding = cmd.health.standingReminder;
        _reported(
          settings.copyWith(
            standingReminder: st.enabled,
            standingStartMin: st.hasStart() ? _minutes(st.start) : null,
            standingEndMin: st.hasEnd() ? _minutes(st.end) : null,
          ),
        );
      case cmdGoalNotificationGet:
        if (!cmd.health.hasGoalNotification()) return;
        _reported(settings.copyWith(goalNotification: cmd.health.goalNotification.enabled));
      case cmdLiveEvent:
        if (!cmd.health.hasRealTimeStats()) {
          link.log.info('Salud en vivo: el reloj mandó el aviso sin datos');
          return;
        }
        final r = cmd.health.realTimeStats;
        _lastLiveAt = DateTime.now();
        _liveRetries = 0;
        if (r.steps != _lastLiveSteps || r.calories != _lastLiveCalories) {
          _lastLiveSteps = r.steps;
          _lastLiveCalories = r.calories;
          link.log.info(
            'Salud en vivo: ${r.steps} pasos, ${r.calories} kcal, ritmo ${r.heartRate}, de pie ${r.standingHours} h',
          );
        }
        emit(
          LiveStatsChanged(
            LiveStats(
              time: DateTime.now(),
              steps: r.steps,
              calories: r.calories,
              heartRate: r.heartRate > 10 ? r.heartRate : null,
              standingHours: r.hasStandingHours() ? r.standingHours : null,
            ),
          ),
        );
    }
  }

  static String _describe(ActivityFileId id) {
    final t = DateTime.fromMillisecondsSinceEpoch((id.timestamp + id.timezone * 900) * 1000, isUtc: true);
    String two(int v) => v.toString().padLeft(2, '0');
    return '${id.typeCode}/${id.subtype}/${id.detailCode} v${id.version} '
        '${two(t.day)}/${two(t.month)} ${two(t.hour)}:${two(t.minute)}';
  }

  static String _hex(List<int> b) => b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
}
