// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_clock.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'wear_common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Schedule extends $pb.GeneratedMessage {
  factory Schedule({
    Alarms? alarms,
    AlarmDetails? createAlarm,
    AlarmInfo? editAlarm,
    $core.int? ackId,
    AlarmDelete? deleteAlarm,
    SleepMode? sleepMode,
    Reminders? reminders,
    WorldClocks? worldClocks,
    $core.int? worldClockStatus,
    ReminderDetails? createReminder,
    ReminderInfo? editReminder,
    ReminderDelete? deleteReminder,
  }) {
    final result = Schedule._();
    if (alarms != null) result.alarms = alarms;
    if (createAlarm != null) result.createAlarm = createAlarm;
    if (editAlarm != null) result.editAlarm = editAlarm;
    if (ackId != null) result.ackId = ackId;
    if (deleteAlarm != null) result.deleteAlarm = deleteAlarm;
    if (sleepMode != null) result.sleepMode = sleepMode;
    if (reminders != null) result.reminders = reminders;
    if (worldClocks != null) result.worldClocks = worldClocks;
    if (worldClockStatus != null) result.worldClockStatus = worldClockStatus;
    if (createReminder != null) result.createReminder = createReminder;
    if (editReminder != null) result.editReminder = editReminder;
    if (deleteReminder != null) result.deleteReminder = deleteReminder;
    return result;
  }

  Schedule._();

  factory Schedule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Schedule()..mergeFromBuffer(data, registry);
  factory Schedule.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Schedule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Schedule',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Schedule.$_createMessage)
    ..aOM<Alarms>(1, _omitFieldNames ? '' : 'alarms', subBuilder: Alarms.$_createMessage)
    ..aOM<AlarmDetails>(2, _omitFieldNames ? '' : 'createAlarm',
        protoName: 'createAlarm', subBuilder: AlarmDetails.$_createMessage)
    ..aOM<AlarmInfo>(3, _omitFieldNames ? '' : 'editAlarm',
        protoName: 'editAlarm', subBuilder: AlarmInfo.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'ackId', protoName: 'ackId', fieldType: $pb.PbFieldType.OU3)
    ..aOM<AlarmDelete>(5, _omitFieldNames ? '' : 'deleteAlarm',
        protoName: 'deleteAlarm', subBuilder: AlarmDelete.$_createMessage)
    ..aOM<SleepMode>(9, _omitFieldNames ? '' : 'sleepMode',
        protoName: 'sleepMode', subBuilder: SleepMode.$_createMessage)
    ..aOM<Reminders>(10, _omitFieldNames ? '' : 'reminders', subBuilder: Reminders.$_createMessage)
    ..aOM<WorldClocks>(11, _omitFieldNames ? '' : 'worldClocks',
        protoName: 'worldClocks', subBuilder: WorldClocks.$_createMessage)
    ..aI(13, _omitFieldNames ? '' : 'worldClockStatus', protoName: 'worldClockStatus', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ReminderDetails>(14, _omitFieldNames ? '' : 'createReminder',
        protoName: 'createReminder', subBuilder: ReminderDetails.$_createMessage)
    ..aOM<ReminderInfo>(15, _omitFieldNames ? '' : 'editReminder',
        protoName: 'editReminder', subBuilder: ReminderInfo.$_createMessage)
    ..aOM<ReminderDelete>(17, _omitFieldNames ? '' : 'deleteReminder',
        protoName: 'deleteReminder', subBuilder: ReminderDelete.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Schedule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Schedule copyWith(void Function(Schedule) updates) =>
      super.copyWith((message) => updates(message as Schedule)) as Schedule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Schedule() / Schedule.new instead')
  static Schedule create() => Schedule._();
  static $pb.GeneratedMessage $_createMessage() => Schedule._();
  @$core.override
  Schedule createEmptyInstance() => Schedule._();
  @$core.pragma('dart2js:noInline')
  static Schedule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Schedule>(Schedule.$_createMessage);
  static Schedule? _defaultInstance;

  /// 17, 0 get
  @$pb.TagNumber(1)
  Alarms get alarms => $_getN(0);
  @$pb.TagNumber(1)
  set alarms(Alarms value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAlarms() => $_has(0);
  @$pb.TagNumber(1)
  void clearAlarms() => $_clearField(1);
  @$pb.TagNumber(1)
  Alarms ensureAlarms() => $_ensure(0);

  /// 17, 1
  @$pb.TagNumber(2)
  AlarmDetails get createAlarm => $_getN(1);
  @$pb.TagNumber(2)
  set createAlarm(AlarmDetails value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCreateAlarm() => $_has(1);
  @$pb.TagNumber(2)
  void clearCreateAlarm() => $_clearField(2);
  @$pb.TagNumber(2)
  AlarmDetails ensureCreateAlarm() => $_ensure(1);

  /// 17, 3 -> returns 17, 5
  @$pb.TagNumber(3)
  AlarmInfo get editAlarm => $_getN(2);
  @$pb.TagNumber(3)
  set editAlarm(AlarmInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEditAlarm() => $_has(2);
  @$pb.TagNumber(3)
  void clearEditAlarm() => $_clearField(3);
  @$pb.TagNumber(3)
  AlarmInfo ensureEditAlarm() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get ackId => $_getIZ(3);
  @$pb.TagNumber(4)
  set ackId($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAckId() => $_has(3);
  @$pb.TagNumber(4)
  void clearAckId() => $_clearField(4);

  /// 17, 4
  @$pb.TagNumber(5)
  AlarmDelete get deleteAlarm => $_getN(4);
  @$pb.TagNumber(5)
  set deleteAlarm(AlarmDelete value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDeleteAlarm() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeleteAlarm() => $_clearField(5);
  @$pb.TagNumber(5)
  AlarmDelete ensureDeleteAlarm() => $_ensure(4);

  /// 17, 8 get | 17, 9 set
  @$pb.TagNumber(9)
  SleepMode get sleepMode => $_getN(5);
  @$pb.TagNumber(9)
  set sleepMode(SleepMode value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSleepMode() => $_has(5);
  @$pb.TagNumber(9)
  void clearSleepMode() => $_clearField(9);
  @$pb.TagNumber(9)
  SleepMode ensureSleepMode() => $_ensure(5);

  /// 17, 14 get: 10 -> 2: 50 // max reminders?
  @$pb.TagNumber(10)
  Reminders get reminders => $_getN(6);
  @$pb.TagNumber(10)
  set reminders(Reminders value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasReminders() => $_has(6);
  @$pb.TagNumber(10)
  void clearReminders() => $_clearField(10);
  @$pb.TagNumber(10)
  Reminders ensureReminders() => $_ensure(6);

  /// 17,10 get/ret | 17,11 create | 17,13 delete
  @$pb.TagNumber(11)
  WorldClocks get worldClocks => $_getN(7);
  @$pb.TagNumber(11)
  set worldClocks(WorldClocks value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasWorldClocks() => $_has(7);
  @$pb.TagNumber(11)
  void clearWorldClocks() => $_clearField(11);
  @$pb.TagNumber(11)
  WorldClocks ensureWorldClocks() => $_ensure(7);

  @$pb.TagNumber(13)
  $core.int get worldClockStatus => $_getIZ(8);
  @$pb.TagNumber(13)
  set worldClockStatus($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(13)
  $core.bool hasWorldClockStatus() => $_has(8);
  @$pb.TagNumber(13)
  void clearWorldClockStatus() => $_clearField(13);

  /// 17, 15
  @$pb.TagNumber(14)
  ReminderDetails get createReminder => $_getN(9);
  @$pb.TagNumber(14)
  set createReminder(ReminderDetails value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasCreateReminder() => $_has(9);
  @$pb.TagNumber(14)
  void clearCreateReminder() => $_clearField(14);
  @$pb.TagNumber(14)
  ReminderDetails ensureCreateReminder() => $_ensure(9);

  /// 17, 17
  @$pb.TagNumber(15)
  ReminderInfo get editReminder => $_getN(10);
  @$pb.TagNumber(15)
  set editReminder(ReminderInfo value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasEditReminder() => $_has(10);
  @$pb.TagNumber(15)
  void clearEditReminder() => $_clearField(15);
  @$pb.TagNumber(15)
  ReminderInfo ensureEditReminder() => $_ensure(10);

  /// 17, 18
  @$pb.TagNumber(17)
  ReminderDelete get deleteReminder => $_getN(11);
  @$pb.TagNumber(17)
  set deleteReminder(ReminderDelete value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasDeleteReminder() => $_has(11);
  @$pb.TagNumber(17)
  void clearDeleteReminder() => $_clearField(17);
  @$pb.TagNumber(17)
  ReminderDelete ensureDeleteReminder() => $_ensure(11);
}

class Alarms extends $pb.GeneratedMessage {
  factory Alarms({
    $core.Iterable<AlarmInfo>? alarm,
    $core.int? maxAlarms,
    $core.int? unknown3,
    $core.int? unknown4,
  }) {
    final result = Alarms._();
    if (alarm != null) result.alarm.addAll(alarm);
    if (maxAlarms != null) result.maxAlarms = maxAlarms;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (unknown4 != null) result.unknown4 = unknown4;
    return result;
  }

  Alarms._();

  factory Alarms.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Alarms()..mergeFromBuffer(data, registry);
  factory Alarms.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Alarms()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Alarms',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Alarms.$_createMessage)
    ..pPM<AlarmInfo>(1, _omitFieldNames ? '' : 'alarm', subBuilder: AlarmInfo.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'maxAlarms', protoName: 'maxAlarms', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'unknown4', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Alarms clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Alarms copyWith(void Function(Alarms) updates) => super.copyWith((message) => updates(message as Alarms)) as Alarms;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Alarms() / Alarms.new instead')
  static Alarms create() => Alarms._();
  static $pb.GeneratedMessage $_createMessage() => Alarms._();
  @$core.override
  Alarms createEmptyInstance() => Alarms._();
  @$core.pragma('dart2js:noInline')
  static Alarms getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Alarms>(Alarms.$_createMessage);
  static Alarms? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AlarmInfo> get alarm => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get maxAlarms => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxAlarms($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxAlarms() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxAlarms() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get unknown4 => $_getIZ(3);
  @$pb.TagNumber(4)
  set unknown4($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnknown4() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnknown4() => $_clearField(4);
}

class AlarmInfo extends $pb.GeneratedMessage {
  factory AlarmInfo({
    $core.int? id,
    AlarmDetails? alarmDetails,
  }) {
    final result = AlarmInfo._();
    if (id != null) result.id = id;
    if (alarmDetails != null) result.alarmDetails = alarmDetails;
    return result;
  }

  AlarmInfo._();

  factory AlarmInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmInfo()..mergeFromBuffer(data, registry);
  factory AlarmInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AlarmInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: AlarmInfo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOM<AlarmDetails>(2, _omitFieldNames ? '' : 'alarmDetails',
        protoName: 'alarmDetails', subBuilder: AlarmDetails.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmInfo copyWith(void Function(AlarmInfo) updates) =>
      super.copyWith((message) => updates(message as AlarmInfo)) as AlarmInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AlarmInfo() / AlarmInfo.new instead')
  static AlarmInfo create() => AlarmInfo._();
  static $pb.GeneratedMessage $_createMessage() => AlarmInfo._();
  @$core.override
  AlarmInfo createEmptyInstance() => AlarmInfo._();
  @$core.pragma('dart2js:noInline')
  static AlarmInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AlarmInfo>(AlarmInfo.$_createMessage);
  static AlarmInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  AlarmDetails get alarmDetails => $_getN(1);
  @$pb.TagNumber(2)
  set alarmDetails(AlarmDetails value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAlarmDetails() => $_has(1);
  @$pb.TagNumber(2)
  void clearAlarmDetails() => $_clearField(2);
  @$pb.TagNumber(2)
  AlarmDetails ensureAlarmDetails() => $_ensure(1);
}

class AlarmDetails extends $pb.GeneratedMessage {
  factory AlarmDetails({
    $0.HourMinute? time,
    $core.int? repeatMode,
    $core.int? repeatFlags,
    $core.bool? enabled,
    $core.int? smart,
  }) {
    final result = AlarmDetails._();
    if (time != null) result.time = time;
    if (repeatMode != null) result.repeatMode = repeatMode;
    if (repeatFlags != null) result.repeatFlags = repeatFlags;
    if (enabled != null) result.enabled = enabled;
    if (smart != null) result.smart = smart;
    return result;
  }

  AlarmDetails._();

  factory AlarmDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmDetails()..mergeFromBuffer(data, registry);
  factory AlarmDetails.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AlarmDetails',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: AlarmDetails.$_createMessage)
    ..aOM<$0.HourMinute>(2, _omitFieldNames ? '' : 'time', subBuilder: $0.HourMinute.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'repeatMode', protoName: 'repeatMode', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'repeatFlags', protoName: 'repeatFlags', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aI(7, _omitFieldNames ? '' : 'smart', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmDetails copyWith(void Function(AlarmDetails) updates) =>
      super.copyWith((message) => updates(message as AlarmDetails)) as AlarmDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AlarmDetails() / AlarmDetails.new instead')
  static AlarmDetails create() => AlarmDetails._();
  static $pb.GeneratedMessage $_createMessage() => AlarmDetails._();
  @$core.override
  AlarmDetails createEmptyInstance() => AlarmDetails._();
  @$core.pragma('dart2js:noInline')
  static AlarmDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AlarmDetails>(AlarmDetails.$_createMessage);
  static AlarmDetails? _defaultInstance;

  @$pb.TagNumber(2)
  $0.HourMinute get time => $_getN(0);
  @$pb.TagNumber(2)
  set time($0.HourMinute value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTime() => $_has(0);
  @$pb.TagNumber(2)
  void clearTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.HourMinute ensureTime() => $_ensure(0);

  @$pb.TagNumber(3)
  $core.int get repeatMode => $_getIZ(1);
  @$pb.TagNumber(3)
  set repeatMode($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(3)
  $core.bool hasRepeatMode() => $_has(1);
  @$pb.TagNumber(3)
  void clearRepeatMode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get repeatFlags => $_getIZ(2);
  @$pb.TagNumber(4)
  set repeatFlags($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(4)
  $core.bool hasRepeatFlags() => $_has(2);
  @$pb.TagNumber(4)
  void clearRepeatFlags() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(3);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(3);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(7)
  $core.int get smart => $_getIZ(4);
  @$pb.TagNumber(7)
  set smart($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(7)
  $core.bool hasSmart() => $_has(4);
  @$pb.TagNumber(7)
  void clearSmart() => $_clearField(7);
}

class AlarmDelete extends $pb.GeneratedMessage {
  factory AlarmDelete({
    $core.Iterable<$core.int>? id,
  }) {
    final result = AlarmDelete._();
    if (id != null) result.id.addAll(id);
    return result;
  }

  AlarmDelete._();

  factory AlarmDelete.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmDelete()..mergeFromBuffer(data, registry);
  factory AlarmDelete.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlarmDelete()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AlarmDelete',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: AlarmDelete.$_createMessage)
    ..p<$core.int>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.PU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmDelete clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlarmDelete copyWith(void Function(AlarmDelete) updates) =>
      super.copyWith((message) => updates(message as AlarmDelete)) as AlarmDelete;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AlarmDelete() / AlarmDelete.new instead')
  static AlarmDelete create() => AlarmDelete._();
  static $pb.GeneratedMessage $_createMessage() => AlarmDelete._();
  @$core.override
  AlarmDelete createEmptyInstance() => AlarmDelete._();
  @$core.pragma('dart2js:noInline')
  static AlarmDelete getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AlarmDelete>(AlarmDelete.$_createMessage);
  static AlarmDelete? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get id => $_getList(0);
}

class SleepMode extends $pb.GeneratedMessage {
  factory SleepMode({
    $core.bool? enabled,
    SleepModeSchedule? schedule,
  }) {
    final result = SleepMode._();
    if (enabled != null) result.enabled = enabled;
    if (schedule != null) result.schedule = schedule;
    return result;
  }

  SleepMode._();

  factory SleepMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SleepMode()..mergeFromBuffer(data, registry);
  factory SleepMode.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SleepMode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SleepMode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: SleepMode.$_createMessage)
    ..a<$core.bool>(1, _omitFieldNames ? '' : 'enabled', $pb.PbFieldType.QB)
    ..aOM<SleepModeSchedule>(2, _omitFieldNames ? '' : 'schedule', subBuilder: SleepModeSchedule.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SleepMode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SleepMode copyWith(void Function(SleepMode) updates) =>
      super.copyWith((message) => updates(message as SleepMode)) as SleepMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SleepMode() / SleepMode.new instead')
  static SleepMode create() => SleepMode._();
  static $pb.GeneratedMessage $_createMessage() => SleepMode._();
  @$core.override
  SleepMode createEmptyInstance() => SleepMode._();
  @$core.pragma('dart2js:noInline')
  static SleepMode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SleepMode>(SleepMode.$_createMessage);
  static SleepMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  SleepModeSchedule get schedule => $_getN(1);
  @$pb.TagNumber(2)
  set schedule(SleepModeSchedule value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSchedule() => $_has(1);
  @$pb.TagNumber(2)
  void clearSchedule() => $_clearField(2);
  @$pb.TagNumber(2)
  SleepModeSchedule ensureSchedule() => $_ensure(1);
}

class SleepModeSchedule extends $pb.GeneratedMessage {
  factory SleepModeSchedule({
    $0.HourMinute? start,
    $0.HourMinute? end,
    $core.int? unknown3,
  }) {
    final result = SleepModeSchedule._();
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    if (unknown3 != null) result.unknown3 = unknown3;
    return result;
  }

  SleepModeSchedule._();

  factory SleepModeSchedule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SleepModeSchedule()..mergeFromBuffer(data, registry);
  factory SleepModeSchedule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SleepModeSchedule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SleepModeSchedule',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: SleepModeSchedule.$_createMessage)
    ..aOM<$0.HourMinute>(1, _omitFieldNames ? '' : 'start', subBuilder: $0.HourMinute.$_createMessage)
    ..aOM<$0.HourMinute>(2, _omitFieldNames ? '' : 'end', subBuilder: $0.HourMinute.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SleepModeSchedule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SleepModeSchedule copyWith(void Function(SleepModeSchedule) updates) =>
      super.copyWith((message) => updates(message as SleepModeSchedule)) as SleepModeSchedule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SleepModeSchedule() / SleepModeSchedule.new instead')
  static SleepModeSchedule create() => SleepModeSchedule._();
  static $pb.GeneratedMessage $_createMessage() => SleepModeSchedule._();
  @$core.override
  SleepModeSchedule createEmptyInstance() => SleepModeSchedule._();
  @$core.pragma('dart2js:noInline')
  static SleepModeSchedule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SleepModeSchedule>(SleepModeSchedule.$_createMessage);
  static SleepModeSchedule? _defaultInstance;

  @$pb.TagNumber(1)
  $0.HourMinute get start => $_getN(0);
  @$pb.TagNumber(1)
  set start($0.HourMinute value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearStart() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.HourMinute ensureStart() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.HourMinute get end => $_getN(1);
  @$pb.TagNumber(2)
  set end($0.HourMinute value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnd() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.HourMinute ensureEnd() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);
}

class Reminders extends $pb.GeneratedMessage {
  factory Reminders({
    $core.Iterable<ReminderInfo>? reminder,
    $core.int? maxReminders,
  }) {
    final result = Reminders._();
    if (reminder != null) result.reminder.addAll(reminder);
    if (maxReminders != null) result.maxReminders = maxReminders;
    return result;
  }

  Reminders._();

  factory Reminders.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Reminders()..mergeFromBuffer(data, registry);
  factory Reminders.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Reminders()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Reminders',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Reminders.$_createMessage)
    ..pPM<ReminderInfo>(1, _omitFieldNames ? '' : 'reminder', subBuilder: ReminderInfo.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'maxReminders', protoName: 'maxReminders', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reminders clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Reminders copyWith(void Function(Reminders) updates) =>
      super.copyWith((message) => updates(message as Reminders)) as Reminders;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Reminders() / Reminders.new instead')
  static Reminders create() => Reminders._();
  static $pb.GeneratedMessage $_createMessage() => Reminders._();
  @$core.override
  Reminders createEmptyInstance() => Reminders._();
  @$core.pragma('dart2js:noInline')
  static Reminders getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Reminders>(Reminders.$_createMessage);
  static Reminders? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ReminderInfo> get reminder => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get maxReminders => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxReminders($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxReminders() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxReminders() => $_clearField(2);
}

class ReminderInfo extends $pb.GeneratedMessage {
  factory ReminderInfo({
    $core.int? id,
    ReminderDetails? reminderDetails,
  }) {
    final result = ReminderInfo._();
    if (id != null) result.id = id;
    if (reminderDetails != null) result.reminderDetails = reminderDetails;
    return result;
  }

  ReminderInfo._();

  factory ReminderInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderInfo()..mergeFromBuffer(data, registry);
  factory ReminderInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReminderInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ReminderInfo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ReminderDetails>(2, _omitFieldNames ? '' : 'reminderDetails',
        protoName: 'reminderDetails', subBuilder: ReminderDetails.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderInfo copyWith(void Function(ReminderInfo) updates) =>
      super.copyWith((message) => updates(message as ReminderInfo)) as ReminderInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReminderInfo() / ReminderInfo.new instead')
  static ReminderInfo create() => ReminderInfo._();
  static $pb.GeneratedMessage $_createMessage() => ReminderInfo._();
  @$core.override
  ReminderInfo createEmptyInstance() => ReminderInfo._();
  @$core.pragma('dart2js:noInline')
  static ReminderInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReminderInfo>(ReminderInfo.$_createMessage);
  static ReminderInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  ReminderDetails get reminderDetails => $_getN(1);
  @$pb.TagNumber(2)
  set reminderDetails(ReminderDetails value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReminderDetails() => $_has(1);
  @$pb.TagNumber(2)
  void clearReminderDetails() => $_clearField(2);
  @$pb.TagNumber(2)
  ReminderDetails ensureReminderDetails() => $_ensure(1);
}

class ReminderDetails extends $pb.GeneratedMessage {
  factory ReminderDetails({
    $0.Date? date,
    $0.Time? time,
    $core.int? repeatMode,
    $core.int? repeatFlags,
    $core.String? title,
  }) {
    final result = ReminderDetails._();
    if (date != null) result.date = date;
    if (time != null) result.time = time;
    if (repeatMode != null) result.repeatMode = repeatMode;
    if (repeatFlags != null) result.repeatFlags = repeatFlags;
    if (title != null) result.title = title;
    return result;
  }

  ReminderDetails._();

  factory ReminderDetails.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderDetails()..mergeFromBuffer(data, registry);
  factory ReminderDetails.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderDetails()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReminderDetails',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ReminderDetails.$_createMessage)
    ..aOM<$0.Date>(1, _omitFieldNames ? '' : 'date', subBuilder: $0.Date.$_createMessage)
    ..aOM<$0.Time>(2, _omitFieldNames ? '' : 'time', subBuilder: $0.Time.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'repeatMode', protoName: 'repeatMode', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'repeatFlags', protoName: 'repeatFlags', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'title');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderDetails clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderDetails copyWith(void Function(ReminderDetails) updates) =>
      super.copyWith((message) => updates(message as ReminderDetails)) as ReminderDetails;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReminderDetails() / ReminderDetails.new instead')
  static ReminderDetails create() => ReminderDetails._();
  static $pb.GeneratedMessage $_createMessage() => ReminderDetails._();
  @$core.override
  ReminderDetails createEmptyInstance() => ReminderDetails._();
  @$core.pragma('dart2js:noInline')
  static ReminderDetails getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReminderDetails>(ReminderDetails.$_createMessage);
  static ReminderDetails? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Date get date => $_getN(0);
  @$pb.TagNumber(1)
  set date($0.Date value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDate() => $_has(0);
  @$pb.TagNumber(1)
  void clearDate() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Date ensureDate() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Time get time => $_getN(1);
  @$pb.TagNumber(2)
  set time($0.Time value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Time ensureTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get repeatMode => $_getIZ(2);
  @$pb.TagNumber(3)
  set repeatMode($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRepeatMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearRepeatMode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get repeatFlags => $_getIZ(3);
  @$pb.TagNumber(4)
  set repeatFlags($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRepeatFlags() => $_has(3);
  @$pb.TagNumber(4)
  void clearRepeatFlags() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get title => $_getSZ(4);
  @$pb.TagNumber(5)
  set title($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearTitle() => $_clearField(5);
}

class ReminderDelete extends $pb.GeneratedMessage {
  factory ReminderDelete({
    $core.Iterable<$core.int>? id,
  }) {
    final result = ReminderDelete._();
    if (id != null) result.id.addAll(id);
    return result;
  }

  ReminderDelete._();

  factory ReminderDelete.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderDelete()..mergeFromBuffer(data, registry);
  factory ReminderDelete.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReminderDelete()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReminderDelete',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ReminderDelete.$_createMessage)
    ..p<$core.int>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.PU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderDelete clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReminderDelete copyWith(void Function(ReminderDelete) updates) =>
      super.copyWith((message) => updates(message as ReminderDelete)) as ReminderDelete;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReminderDelete() / ReminderDelete.new instead')
  static ReminderDelete create() => ReminderDelete._();
  static $pb.GeneratedMessage $_createMessage() => ReminderDelete._();
  @$core.override
  ReminderDelete createEmptyInstance() => ReminderDelete._();
  @$core.pragma('dart2js:noInline')
  static ReminderDelete getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReminderDelete>(ReminderDelete.$_createMessage);
  static ReminderDelete? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get id => $_getList(0);
}

class WorldClocks extends $pb.GeneratedMessage {
  factory WorldClocks({
    $core.Iterable<$core.String>? worldClock,
  }) {
    final result = WorldClocks._();
    if (worldClock != null) result.worldClock.addAll(worldClock);
    return result;
  }

  WorldClocks._();

  factory WorldClocks.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorldClocks()..mergeFromBuffer(data, registry);
  factory WorldClocks.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorldClocks()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorldClocks',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorldClocks.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'worldClock', protoName: 'worldClock')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorldClocks clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorldClocks copyWith(void Function(WorldClocks) updates) =>
      super.copyWith((message) => updates(message as WorldClocks)) as WorldClocks;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorldClocks() / WorldClocks.new instead')
  static WorldClocks create() => WorldClocks._();
  static $pb.GeneratedMessage $_createMessage() => WorldClocks._();
  @$core.override
  WorldClocks createEmptyInstance() => WorldClocks._();
  @$core.pragma('dart2js:noInline')
  static WorldClocks getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorldClocks>(WorldClocks.$_createMessage);
  static WorldClocks? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get worldClock => $_getList(0);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
