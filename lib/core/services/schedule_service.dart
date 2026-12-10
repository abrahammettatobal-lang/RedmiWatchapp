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
  static const cmdWorldClocksGet = 10;
  static const cmdWorldClocksSet = 11;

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

  List<Alarm> get cachedAlarms => _alarms;

  @override
  void initialize() => send(cmdAlarmsGet);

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
