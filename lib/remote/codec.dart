// SPDX-License-Identifier: AGPL-3.0-or-later
//
// JSON for the domain models, so the phone and the PC can talk about them.

import 'dart:convert';
import 'dart:typed_data';

import '../domain/models.dart';

int _ms(DateTime d) => d.millisecondsSinceEpoch;
DateTime _dt(Object? v) => DateTime.fromMillisecondsSinceEpoch((v as num).toInt());
T _enum<T extends Enum>(List<T> values, Object? name, T fallback) =>
    values.where((e) => e.name == name).firstOrNull ?? fallback;
int? _int(Object? v) => (v as num?)?.toInt();
double? _dbl(Object? v) => (v as num?)?.toDouble();
Map<String, Object?> _m(Object? v) => (v as Map).cast<String, Object?>();
List<Map<String, Object?>> _l(Object? v) => [for (final e in (v as List? ?? const [])) _m(e)];

class Codec {
  // Device
  static Map<String, Object?> deviceInfo(DeviceInfo d) => {
    'model': d.model,
    'fw': d.firmware,
    'sn': d.serial,
    'mac': d.mac,
  };
  static DeviceInfo toDeviceInfo(Object? j) {
    final m = _m(j);
    return DeviceInfo(model: '${m['model']}', firmware: '${m['fw']}', serial: '${m['sn']}', mac: '${m['mac']}');
  }

  static Map<String, Object?> battery(BatteryState b) => {'p': b.percent, 'c': b.charging};
  static Map<String, Object?> live(LiveStats l) => {
    't': l.time.millisecondsSinceEpoch,
    's': l.steps,
    'c': l.calories,
    'hr': ?l.heartRate,
    'st': ?l.standingHours,
  };
  static LiveStats toLive(Object? j) {
    final m = _m(j);
    return LiveStats(
      time: DateTime.fromMillisecondsSinceEpoch(_int(m['t']) ?? 0),
      steps: _int(m['s']) ?? 0,
      calories: _int(m['c']) ?? 0,
      heartRate: _int(m['hr']),
      standingHours: _int(m['st']),
    );
  }

  static BatteryState toBattery(Object? j) {
    final m = _m(j);
    return BatteryState(_int(m['p']) ?? 0, charging: m['c'] == true);
  }

  // Notifications and calls
  static Map<String, Object?> notification(WatchNotification n) => {
    'id': n.id,
    'app': n.appId,
    'appName': n.appName,
    'title': n.title,
    'body': n.body,
    'when': _ms(n.when),
    'replies': n.quickReplies,
  };
  static WatchNotification toNotification(Object? j) {
    final m = _m(j);
    return WatchNotification(
      id: _int(m['id']) ?? 0,
      appId: '${m['app']}',
      appName: '${m['appName']}',
      title: '${m['title']}',
      body: '${m['body']}',
      when: _dt(m['when']),
      quickReplies: [for (final r in (m['replies'] as List? ?? const [])) '$r'],
    );
  }

  static Map<String, Object?> call(IncomingCall c) => {'n': c.number, 'name': c.contactName, 's': c.state.name};
  static IncomingCall toCall(Object? j) {
    final m = _m(j);
    return IncomingCall(
      '${m['n']}',
      contactName: m['name'] as String?,
      state: _enum(CallState.values, m['s'], CallState.ringing),
    );
  }

  // Alarms and clocks
  static Map<String, Object?> alarm(Alarm a) => {
    'id': a.id,
    'h': a.hour,
    'm': a.minute,
    'on': a.enabled,
    'smart': a.smart,
    'rep': a.repeatMask,
    'label': a.label,
  };
  static Alarm toAlarm(Object? j) {
    final m = _m(j);
    return Alarm(
      id: _int(m['id']) ?? 0,
      hour: _int(m['h']) ?? 0,
      minute: _int(m['m']) ?? 0,
      enabled: m['on'] != false,
      smart: m['smart'] == true,
      repeatMask: _int(m['rep']) ?? 0,
      label: '${m['label'] ?? ''}',
    );
  }

  static Map<String, Object?> reminder(WatchReminder r) => {
    'id': r.id,
    'title': r.title,
    'at': r.when.millisecondsSinceEpoch,
    'rep': r.repeat.name,
  };
  static WatchReminder toReminder(Object? j) {
    final m = _m(j);
    return WatchReminder(
      id: _int(m['id']) ?? 0,
      title: '${m['title'] ?? ''}',
      when: DateTime.fromMillisecondsSinceEpoch(_int(m['at']) ?? 0),
      repeat: _enum(ReminderRepeat.values, m['rep'], ReminderRepeat.once),
    );
  }

  static Map<String, Object?> clock(WorldClock c) => {'id': c.id, 'label': c.label, 'tz': c.timeZone};
  static WorldClock toClock(Object? j) {
    final m = _m(j);
    return WorldClock('${m['id']}', '${m['label']}', '${m['tz']}');
  }

  // Weather and media
  static Map<String, Object?> weather(WeatherReport w) => {
    'loc': w.location,
    'upd': _ms(w.updated),
    't': w.temperatureC,
    'feel': w.feelsLikeC,
    'hum': w.humidity,
    'wind': w.windKmh,
    'uv': w.uvIndex,
    'cond': w.condition.name,
    'daily': [
      for (final d in w.daily) {'d': _ms(d.date), 'min': d.minC, 'max': d.maxC, 'cond': d.condition.name},
    ],
  };
  static WeatherReport toWeather(Object? j) {
    final m = _m(j);
    return WeatherReport(
      location: '${m['loc']}',
      updated: _dt(m['upd']),
      temperatureC: _dbl(m['t']) ?? 0,
      feelsLikeC: _dbl(m['feel']) ?? 0,
      humidity: _int(m['hum']) ?? 0,
      windKmh: _dbl(m['wind']) ?? 0,
      uvIndex: _int(m['uv']) ?? 0,
      condition: _enum(WeatherCondition.values, m['cond'], WeatherCondition.unknown),
      daily: [
        for (final d in _l(m['daily']))
          DailyForecast(
            _dt(d['d']),
            _dbl(d['min']) ?? 0,
            _dbl(d['max']) ?? 0,
            _enum(WeatherCondition.values, d['cond'], WeatherCondition.unknown),
          ),
      ],
    );
  }

  static Map<String, Object?> media(MediaInfo i) => {
    'title': i.title,
    'artist': i.artist,
    'album': i.album,
    'state': i.state.name,
    'pos': i.position.inMilliseconds,
    'dur': i.duration.inMilliseconds,
    'vol': i.volume,
  };
  static MediaInfo toMedia(Object? j) {
    final m = _m(j);
    return MediaInfo(
      title: '${m['title'] ?? ''}',
      artist: '${m['artist'] ?? ''}',
      album: '${m['album'] ?? ''}',
      state: _enum(PlaybackState.values, m['state'], PlaybackState.stopped),
      position: Duration(milliseconds: _int(m['pos']) ?? 0),
      duration: Duration(milliseconds: _int(m['dur']) ?? 0),
      volume: _int(m['vol']) ?? 50,
    );
  }

  // Health
  static Map<String, Object?> health(HealthBatch b) => {
    'totals': [
      for (final t in b.totals)
        {
          'd': t.key,
          'st': t.steps,
          'cal': t.calories,
          'acal': t.activeCalories,
          'rhr': t.restingHr,
          'maxhr': t.maxHr,
          'minhr': t.minHr,
          'hr': t.avgHr,
          'sx': t.avgStress,
          'o2': t.avgSpo2,
          'sth': t.standingHours,
        },
    ],
    'samples': [
      for (final s in b.samples)
        {
          't': _ms(s.time),
          'st': s.steps,
          if (s.heartRate != null) 'hr': s.heartRate,
          if (s.spo2 != null) 'o2': s.spo2,
          if (s.stress != null) 'sx': s.stress,
          'cal': s.calories,
        },
    ],
    'sleep': [
      for (final s in b.sleep) {'a': _ms(s.start), 'b': _ms(s.end), 'st': s.stage.name},
    ],
    'workouts': [
      for (final w in b.workouts)
        {
          'id': w.id,
          'type': w.type,
          'a': _ms(w.start),
          'b': _ms(w.end),
          'cal': w.calories,
          'km': w.distanceKm,
          'hr': w.avgHeartRate,
          'track': [
            for (final p in w.track) [_ms(p.time), p.lat, p.lon, p.altitude],
          ],
        },
    ],
  };
  static HealthBatch toHealth(Object? j) {
    final m = _m(j);
    return HealthBatch(
      samples: [
        for (final s in _l(m['samples']))
          ActivitySample(
            time: _dt(s['t']),
            steps: _int(s['st']) ?? 0,
            heartRate: _int(s['hr']),
            spo2: _int(s['o2']),
            stress: _int(s['sx']),
            calories: _dbl(s['cal']) ?? 0,
          ),
      ],
      sleep: [
        for (final s in _l(m['sleep']))
          SleepSegment(_dt(s['a']), _dt(s['b']), _enum(SleepStage.values, s['st'], SleepStage.light)),
      ],
      workouts: [
        for (final w in _l(m['workouts']))
          Workout(
            id: '${w['id']}',
            type: '${w['type']}',
            start: _dt(w['a']),
            end: _dt(w['b']),
            calories: _int(w['cal']) ?? 0,
            distanceKm: _dbl(w['km']),
            avgHeartRate: _int(w['hr']),
            track: [
              for (final p in (w['track'] as List? ?? const []).cast<List<Object?>>())
                GpsPoint(_dt(p[0]), _dbl(p[1]) ?? 0, _dbl(p[2]) ?? 0, altitude: _dbl(p[3])),
            ],
          ),
      ],
      totals: [
        for (final t in _l(m['totals']))
          if (_parseDay(t['d']) case final day?)
            DailyTotals(
              day: day,
              steps: _int(t['st']),
              calories: _int(t['cal']),
              activeCalories: _int(t['acal']),
              restingHr: _int(t['rhr']),
              maxHr: _int(t['maxhr']),
              minHr: _int(t['minhr']),
              avgHr: _int(t['hr']),
              avgStress: _int(t['sx']),
              avgSpo2: _int(t['o2']),
              standingHours: _int(t['sth']),
            ),
      ],
    );
  }

  static DateTime? _parseDay(Object? v) {
    final d = DateTime.tryParse('$v');
    return d == null ? null : DateTime.utc(d.year, d.month, d.day);
  }

  // Apps
  static Map<String, Object?> app(InstalledApp a) => {
    'pkg': a.packageName,
    'name': a.name,
    'ver': a.version,
    'kind': a.kind.name,
    'rm': a.removable,
  };
  static InstalledApp toApp(Object? j) {
    final m = _m(j);
    return InstalledApp(
      '${m['pkg']}',
      '${m['name']}',
      '${m['ver']}',
      _enum(InstallableKind.values, m['kind'], InstallableKind.quickApp),
      removable: m['rm'] != false,
    );
  }

  static Map<String, Object?> progress(InstallProgress p) => {
    'sent': p.sentBytes,
    'total': p.totalBytes,
    'stage': p.stage,
  };
  static InstallProgress toProgress(Object? j) {
    final m = _m(j);
    return InstallProgress(_int(m['sent']) ?? 0, _int(m['total']) ?? 0, '${m['stage']}');
  }

  // Calendar and contacts
  static Map<String, Object?> event(CalendarEntry e) => {
    'id': e.id,
    'title': e.title,
    'a': _ms(e.start),
    'b': _ms(e.end),
    'loc': e.location,
    'all': e.allDay,
  };
  static CalendarEntry toEvent(Object? j) {
    final m = _m(j);
    return CalendarEntry(
      '${m['id']}',
      '${m['title']}',
      _dt(m['a']),
      _dt(m['b']),
      location: '${m['loc'] ?? ''}',
      allDay: m['all'] == true,
    );
  }

  static Map<String, Object?> contact(WatchContact c) => {'n': c.name, 't': c.number};
  static WatchContact toContact(Object? j) {
    final m = _m(j);
    return WatchContact('${m['n']}', '${m['t']}');
  }

  // Settings
  static Map<String, Object?> settings(WatchSettings s) => {
    'use24h': s.use24h,
    'lang': s.language,
    'steps': s.stepGoal,
    'kcal': s.calorieGoal,
    'hr': s.heartRateMonitoring,
    'hrMin': s.heartRateIntervalMin,
    'o2': s.spo2Monitoring,
    'stress': s.stressMonitoring,
    'aod': s.alwaysOnDisplay,
    'lift': s.wristLift,
    'sit': s.sedentaryReminder,
    'hrHi': s.heartRateHighAlert,
    'hrLo': s.heartRateLowAlert,
    'o2Lo': s.spo2LowAlert,
    'sleepHr': s.sleepHeartRate,
    'relax': s.relaxReminder,
    'sitFrom': s.sedentaryStartMin,
    'sitTo': s.sedentaryEndMin,
    'goalNotif': s.goalNotification,
    'profile': s.profile?.toJson(),
    'sleepOn': s.sleepModeScheduled,
    'sleepFrom': s.sleepStartMin,
    'sleepTo': s.sleepEndMin,
    'screenOn': s.screenOnNotifications,
    'clockFix': s.clockCorrectionMin,
  }..removeWhere((_, v) => v == null);
  static WatchSettings toSettings(Object? j) {
    final m = _m(j);
    return WatchSettings(
      use24h: m['use24h'] as bool?,
      language: m['lang'] as String?,
      stepGoal: _int(m['steps']),
      calorieGoal: _int(m['kcal']),
      heartRateMonitoring: m['hr'] as bool?,
      heartRateIntervalMin: _int(m['hrMin']),
      spo2Monitoring: m['o2'] as bool?,
      stressMonitoring: m['stress'] as bool?,
      alwaysOnDisplay: m['aod'] as bool?,
      wristLift: m['lift'] as bool?,
      sedentaryReminder: m['sit'] as bool?,
      heartRateHighAlert: _int(m['hrHi']),
      heartRateLowAlert: _int(m['hrLo']),
      spo2LowAlert: _int(m['o2Lo']),
      sleepHeartRate: m['sleepHr'] as bool?,
      relaxReminder: m['relax'] as bool?,
      sedentaryStartMin: _int(m['sitFrom']),
      sedentaryEndMin: _int(m['sitTo']),
      goalNotification: m['goalNotif'] as bool?,
      profile: m['profile'] == null ? null : UserProfile.fromJson(_m(m['profile'])),
      sleepModeScheduled: m['sleepOn'] as bool?,
      sleepStartMin: _int(m['sleepFrom']),
      sleepEndMin: _int(m['sleepTo']),
      screenOnNotifications: m['screenOn'] as bool?,
      clockCorrectionMin: _int(m['clockFix']),
    );
  }

  // Events from the watch
  static Map<String, Object?>? watchEvent(WatchEvent e) => switch (e) {
    FindPhoneRequested(:final start) => {'k': 'findPhone', 'on': start},
    MediaCommandFromWatch(:final command) => {'k': 'media', 'cmd': command.name},
    CallActionFromWatch(:final accept, :final mute) => {'k': 'call', 'accept': accept, 'mute': mute},
    NotificationReplyFromWatch(:final notificationId, :final text) => {
      'k': 'reply',
      'id': notificationId,
      'text': text,
    },
    NotificationDismissedOnWatch(:final notificationId) => {'k': 'dismiss', 'id': notificationId},
    BatteryChanged(:final battery) => {'k': 'battery', 'b': Codec.battery(battery)},
    WearStateChanged(:final onWrist) => {'k': 'wear', 'on': onWrist},
    HealthDataAvailable() => {'k': 'health'},
    SilentModeFromWatch(:final silent) => {'k': 'silent', 'on': silent},
    SleepStateChanged(:final asleep) => {'k': 'sleep', 'on': asleep},
    OpenOnPhoneRequested(:final notificationId) => {'k': 'open', 'id': notificationId},
    // Phone-only requests stay on the phone.
    // Live totals reach the PC in the session state, not as events.
    LiveStatsChanged() ||
    WatchAppMessage() ||
    SmsReplyFromWatch() ||
    WeatherRequested() ||
    MediaInfoRequested() ||
    ContactLookupRequested() => null,
  };

  static WatchEvent? toWatchEvent(Object? j) {
    final m = _m(j);
    return switch (m['k']) {
      'findPhone' => FindPhoneRequested(m['on'] == true),
      'media' => MediaCommandFromWatch(_enum(MediaCommand.values, m['cmd'], MediaCommand.playPause)),
      'call' => CallActionFromWatch(accept: m['accept'] == true, mute: m['mute'] == true),
      'reply' => NotificationReplyFromWatch(_int(m['id']) ?? 0, '${m['text']}'),
      'dismiss' => NotificationDismissedOnWatch(_int(m['id']) ?? 0),
      'battery' => BatteryChanged(toBattery(m['b'])),
      'wear' => WearStateChanged(m['on'] == true),
      'health' => const HealthDataAvailable(),
      'silent' => SilentModeFromWatch(m['on'] == true),
      'sleep' => SleepStateChanged(m['on'] == true),
      'open' => OpenOnPhoneRequested(_int(m['id']) ?? 0),
      _ => null,
    };
  }

  static String bytes(Uint8List b) => base64Encode(b);
  static Uint8List toBytes(Object? s) => base64Decode('$s');
}
