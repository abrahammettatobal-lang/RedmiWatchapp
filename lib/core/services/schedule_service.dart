// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiScheduleService.java), AGPL-3.0-or-later.

import 'dart:async';

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_clock.pb.dart';
import '../protocol/gen/xiaomi/wear_common.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class ScheduleService extends WatchService {
  ScheduleService(super.link, super.events);

  static const cmdAlarmsGet = 0;
  static const cmdAlarmsCreate = 1;
  static const cmdAlarmsEdit = 2;
  static const cmdAlarmsDelete = 4;
  static const cmdSleepModeGet = 8;
  static const cmdSleepModeSet = 9;
  static const cmdWorldClocksGet = 10;
  static const cmdWorldClocksSet = 11;
  static const cmdRemindersGet = 14;
  static const cmdRemindersCreate = 15;
  static const cmdRemindersEdit = 17;
  static const cmdRemindersDelete = 18;

  static const reminderOnce = 0;
  static const reminderDaily = 1;
  static const reminderWeekly = 5;
  static const reminderMonthly = 7;
  static const reminderYearly = 8;

  static const repeatOnce = 0;
  static const repeatDaily = 1;
  static const repeatWeekly = 5;
  static const alarmSmart = 1;
  static const alarmNormal = 2;

  /// Zone codes the watch understands. Gadgetbridge only knows these two; any
  /// other code read back from the watch is kept as is.
  static const knownWorldClockCodes = {'Europe/Lisbon': 'C173', 'Australia/Sydney': 'C151'};

  @override
  int get commandType => CommandType.schedule;

  List<Alarm> _alarms = const [];
  int maxAlarms = 10;
  List<String> _clockCodes = const [];
  final _alarmWaiters = <Completer<List<Alarm>>>[];
  final _clockWaiters = <Completer<List<String>>>[];

  List<WatchReminder> _reminders = const [];
  int maxReminders = 10;
  final _reminderWaiters = <Completer<List<WatchReminder>>>[];

  /// The sleep mode schedule as the watch reported it.
  SleepMode? sleepMode;

  /// Called when the watch reports its sleep mode.
  void Function()? onSleepMode;

  List<Alarm> get cachedAlarms => _alarms;

  @override
  void initialize() {
    send(cmdAlarmsGet);
    send(cmdSleepModeGet);
  }

  static int _minutes(HourMinute t) => t.hour * 60 + t.minute;
  static HourMinute _hm(int m) => HourMinute(hour: (m ~/ 60) % 24, minute: m % 60);

  bool? get sleepModeScheduled => sleepMode?.enabled;
  int? get sleepStartMin => sleepMode?.schedule.hasStart() ?? false ? _minutes(sleepMode!.schedule.start) : null;
  int? get sleepEndMin => sleepMode?.schedule.hasEnd() ?? false ? _minutes(sleepMode!.schedule.end) : null;

  /// Changes the sleep mode schedule; null keeps what the watch has.
  void setSleepMode({bool? enabled, int? startMin, int? endMin}) {
    final m = SleepMode(
      enabled: enabled ?? sleepModeScheduled ?? false,
      schedule: SleepModeSchedule(
        start: _hm(startMin ?? sleepStartMin ?? 23 * 60),
        end: _hm(endMin ?? sleepEndMin ?? 7 * 60),
        unknown3: 0,
      ),
    );
    sleepMode = m;
    send(cmdSleepModeSet, (c) => c.schedule = Schedule(sleepMode: m));
  }

  /// The watch takes reminder times in UTC (Gadgetbridge found the same).
  static ReminderDetails reminderDetails(WatchReminder r) {
    final w = r.when.toUtc();
    final d = ReminderDetails(
      date: Date(year: w.year, month: w.month, day: w.day),
      time: Time(hour: w.hour, minute: w.minute, second: 0, millisecond: 0),
      title: r.title,
      repeatMode: switch (r.repeat) {
        ReminderRepeat.once => reminderOnce,
        ReminderRepeat.daily => reminderDaily,
        ReminderRepeat.weekly => reminderWeekly,
        ReminderRepeat.monthly => reminderMonthly,
        ReminderRepeat.yearly => reminderYearly,
      },
    );
    // Monday is 1, as in Gadgetbridge.
    if (r.repeat == ReminderRepeat.weekly) d.repeatFlags = w.weekday;
    return d;
  }

  static WatchReminder reminderFrom(ReminderInfo info) {
    final d = info.reminderDetails;
    return WatchReminder(
      id: info.id,
      title: d.title,
      when: DateTime.utc(d.date.year, d.date.month, d.date.day, d.time.hour, d.time.minute).toLocal(),
      repeat: switch (d.repeatMode) {
        reminderDaily => ReminderRepeat.daily,
        reminderWeekly => ReminderRepeat.weekly,
        reminderMonthly => ReminderRepeat.monthly,
        reminderYearly => ReminderRepeat.yearly,
        _ => ReminderRepeat.once,
      },
    );
  }

  Future<List<WatchReminder>> reminders() {
    final c = Completer<List<WatchReminder>>();
    _reminderWaiters.add(c);
    send(cmdRemindersGet);
    return c.future.timeout(const Duration(seconds: 10));
  }

  /// Creates the reminder when its id is 0 (or unknown), edits it otherwise.
  Future<List<WatchReminder>> saveReminder(WatchReminder r) {
    final exists = r.id > 0 && _reminders.any((x) => x.id == r.id);
    if (!exists && _reminders.length >= maxReminders) {
      return Future.error(StateError('El reloj admite hasta $maxReminders recordatorios.'));
    }
    final details = reminderDetails(r);
    if (exists) {
      send(
        cmdRemindersEdit,
        (c) => c.schedule = Schedule(
          editReminder: ReminderInfo(id: r.id, reminderDetails: details),
        ),
      );
    } else {
      send(cmdRemindersCreate, (c) => c.schedule = Schedule(createReminder: details));
    }
    return reminders();
  }

  Future<List<WatchReminder>> deleteReminders(List<int> ids) {
    send(cmdRemindersDelete, (c) => c.schedule = Schedule(deleteReminder: ReminderDelete(id: ids)));
    return reminders();
  }

  /// Bit 0 = Monday in both the app and the watch's weekly flags.
  static AlarmDetails detailsFor(Alarm a) {
    final d = AlarmDetails(
      time: HourMinute(hour: a.hour, minute: a.minute),
      enabled: a.enabled,
      smart: a.smart ? alarmSmart : alarmNormal,
    );
    if (a.repeatMask == 0) {
      d.repeatMode = repeatOnce;
    } else if (a.repeatMask == 0x7f) {
      d.repeatMode = repeatDaily;
    } else {
      d.repeatMode = repeatWeekly;
      d.repeatFlags = a.repeatMask;
    }
    return d;
  }

  static Alarm alarmFrom(AlarmInfo info) {
    final d = info.alarmDetails;
    final mask = switch (d.repeatMode) {
      repeatDaily => 0x7f,
      repeatWeekly => d.repeatFlags & 0x7f,
      _ => 0,
    };
    return Alarm(
      id: info.id,
      hour: d.time.hour,
      minute: d.time.minute,
      enabled: d.enabled,
      smart: d.smart == alarmSmart,
      repeatMask: mask,
    );
  }

  Future<List<Alarm>> alarms() {
    final c = Completer<List<Alarm>>();
    _alarmWaiters.add(c);
    send(cmdAlarmsGet);
    return c.future.timeout(const Duration(seconds: 10));
  }

  /// Creates the alarm when [Alarm.id] is 0 (or unknown), edits it otherwise.
  Future<List<Alarm>> save(Alarm a) {
    final exists = a.id > 0 && _alarms.any((x) => x.id == a.id);
    if (!exists && _alarms.length >= maxAlarms) {
      return Future.error(StateError('El reloj admite hasta $maxAlarms alarmas.'));
    }
    final details = detailsFor(a);
    if (exists) {
      send(
        cmdAlarmsEdit,
        (c) => c.schedule = Schedule(
          editAlarm: AlarmInfo(id: a.id, alarmDetails: details),
        ),
      );
    } else {
      send(cmdAlarmsCreate, (c) => c.schedule = Schedule(createAlarm: details));
    }
    return alarms();
  }

  Future<List<Alarm>> delete(List<int> ids) {
    send(cmdAlarmsDelete, (c) => c.schedule = Schedule(deleteAlarm: AlarmDelete(id: ids)));
    return alarms();
  }

  Future<List<String>> worldClockCodes() {
    final c = Completer<List<String>>();
    _clockWaiters.add(c);
    send(cmdWorldClocksGet);
    return c.future.timeout(const Duration(seconds: 10), onTimeout: () => _clockCodes);
  }

  void setWorldClockCodes(List<String> codes) {
    _clockCodes = List.of(codes);
    send(cmdWorldClocksSet, (c) => c.schedule = Schedule(worldClocks: WorldClocks(worldClock: codes.take(20))));
  }

  @override
  void handle(Command cmd) {
    switch (cmd.subtype) {
      case cmdAlarmsGet:
        final a = cmd.schedule.alarms;
        if (a.hasMaxAlarms() && a.maxAlarms > 0) maxAlarms = a.maxAlarms;
        _alarms = [for (final i in a.alarm) alarmFrom(i)];
        for (final w in _alarmWaiters) {
          if (!w.isCompleted) w.complete(_alarms);
        }
        _alarmWaiters.clear();
      case cmdRemindersGet:
        final r = cmd.schedule.reminders;
        if (r.hasMaxReminders() && r.maxReminders > 0) maxReminders = r.maxReminders;
        _reminders = [for (final i in r.reminder) reminderFrom(i)];
        for (final w in _reminderWaiters) {
          if (!w.isCompleted) w.complete(_reminders);
        }
        _reminderWaiters.clear();
      case cmdSleepModeGet:
        if (!cmd.schedule.hasSleepMode()) return;
        sleepMode = cmd.schedule.sleepMode;
        onSleepMode?.call();
      case cmdWorldClocksGet:
        _clockCodes = List.of(cmd.schedule.worldClocks.worldClock);
        for (final w in _clockWaiters) {
          if (!w.isCompleted) w.complete(_clockCodes);
        }
        _clockWaiters.clear();
      default:
        break; // create/edit/delete acks: alarms() re-reads the list
    }
  }
}
