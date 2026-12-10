// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_fitness.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'wear_common.pb.dart' as $0;
import 'wear_fitness.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'wear_fitness.pbenum.dart';

class Health extends $pb.GeneratedMessage {
  factory Health({
    UserInfo? userInfo,
    $core.List<$core.int>? activityRequestFileIds,
    $core.List<$core.int>? activitySyncAckFileIds,
    ActivitySyncRequestToday? activitySyncRequestToday,
    SpO2? spo2,
    HeartRate? heartRate,
    StandingReminder? standingReminder,
    Stress? stress,
    GoalNotification? goalNotification,
    VitalityScore? vitalityScore,
    RawSensorBatch? rawSensorBatch,
    WorkoutStatusWatch? workoutStatusWatch,
    WorkoutStatusWatchV2? workoutStatusWatchV2,
    WorkoutOpenWatch? workoutOpenWatch,
    WorkoutOpenReply? workoutOpenReply,
    GoalsConfig? goalsConfig,
    RealTimeStats? realTimeStats,
    WorkoutLocation? workoutLocation,
    WorkoutStatsPhone? workoutStatsPhone,
    WorkoutStatsWatch? workoutStatsWatch,
  }) {
    final result = Health._();
    if (userInfo != null) result.userInfo = userInfo;
    if (activityRequestFileIds != null) result.activityRequestFileIds = activityRequestFileIds;
    if (activitySyncAckFileIds != null) result.activitySyncAckFileIds = activitySyncAckFileIds;
    if (activitySyncRequestToday != null) result.activitySyncRequestToday = activitySyncRequestToday;
    if (spo2 != null) result.spo2 = spo2;
    if (heartRate != null) result.heartRate = heartRate;
    if (standingReminder != null) result.standingReminder = standingReminder;
    if (stress != null) result.stress = stress;
    if (goalNotification != null) result.goalNotification = goalNotification;
    if (vitalityScore != null) result.vitalityScore = vitalityScore;
    if (rawSensorBatch != null) result.rawSensorBatch = rawSensorBatch;
    if (workoutStatusWatch != null) result.workoutStatusWatch = workoutStatusWatch;
    if (workoutStatusWatchV2 != null) result.workoutStatusWatchV2 = workoutStatusWatchV2;
    if (workoutOpenWatch != null) result.workoutOpenWatch = workoutOpenWatch;
    if (workoutOpenReply != null) result.workoutOpenReply = workoutOpenReply;
    if (goalsConfig != null) result.goalsConfig = goalsConfig;
    if (realTimeStats != null) result.realTimeStats = realTimeStats;
    if (workoutLocation != null) result.workoutLocation = workoutLocation;
    if (workoutStatsPhone != null) result.workoutStatsPhone = workoutStatsPhone;
    if (workoutStatsWatch != null) result.workoutStatsWatch = workoutStatsWatch;
    return result;
  }

  Health._();

  factory Health.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Health()..mergeFromBuffer(data, registry);
  factory Health.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Health()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Health',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Health.$_createMessage)
    ..aOM<UserInfo>(1, _omitFieldNames ? '' : 'userInfo', protoName: 'userInfo', subBuilder: UserInfo.$_createMessage)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'activityRequestFileIds', $pb.PbFieldType.OY,
        protoName: 'activityRequestFileIds')
    ..a<$core.List<$core.int>>(3, _omitFieldNames ? '' : 'activitySyncAckFileIds', $pb.PbFieldType.OY,
        protoName: 'activitySyncAckFileIds')
    ..aOM<ActivitySyncRequestToday>(5, _omitFieldNames ? '' : 'activitySyncRequestToday',
        protoName: 'activitySyncRequestToday', subBuilder: ActivitySyncRequestToday.$_createMessage)
    ..aOM<SpO2>(7, _omitFieldNames ? '' : 'spo2', subBuilder: SpO2.$_createMessage)
    ..aOM<HeartRate>(8, _omitFieldNames ? '' : 'heartRate',
        protoName: 'heartRate', subBuilder: HeartRate.$_createMessage)
    ..aOM<StandingReminder>(9, _omitFieldNames ? '' : 'standingReminder',
        protoName: 'standingReminder', subBuilder: StandingReminder.$_createMessage)
    ..aOM<Stress>(10, _omitFieldNames ? '' : 'stress', subBuilder: Stress.$_createMessage)
    ..aOM<GoalNotification>(13, _omitFieldNames ? '' : 'goalNotification',
        protoName: 'goalNotification', subBuilder: GoalNotification.$_createMessage)
    ..aOM<VitalityScore>(14, _omitFieldNames ? '' : 'vitalityScore',
        protoName: 'vitalityScore', subBuilder: VitalityScore.$_createMessage)
    ..aOM<RawSensorBatch>(15, _omitFieldNames ? '' : 'rawSensorBatch',
        protoName: 'rawSensorBatch', subBuilder: RawSensorBatch.$_createMessage)
    ..aOM<WorkoutStatusWatch>(20, _omitFieldNames ? '' : 'workoutStatusWatch',
        protoName: 'workoutStatusWatch', subBuilder: WorkoutStatusWatch.$_createMessage)
    ..aOM<WorkoutStatusWatchV2>(24, _omitFieldNames ? '' : 'workoutStatusWatchV2',
        protoName: 'workoutStatusWatchV2', subBuilder: WorkoutStatusWatchV2.$_createMessage)
    ..aOM<WorkoutOpenWatch>(25, _omitFieldNames ? '' : 'workoutOpenWatch',
        protoName: 'workoutOpenWatch', subBuilder: WorkoutOpenWatch.$_createMessage)
    ..aOM<WorkoutOpenReply>(26, _omitFieldNames ? '' : 'workoutOpenReply',
        protoName: 'workoutOpenReply', subBuilder: WorkoutOpenReply.$_createMessage)
    ..aOM<GoalsConfig>(38, _omitFieldNames ? '' : 'goalsConfig',
        protoName: 'goalsConfig', subBuilder: GoalsConfig.$_createMessage)
    ..aOM<RealTimeStats>(39, _omitFieldNames ? '' : 'realTimeStats',
        protoName: 'realTimeStats', subBuilder: RealTimeStats.$_createMessage)
    ..aOM<WorkoutLocation>(40, _omitFieldNames ? '' : 'workoutLocation',
        protoName: 'workoutLocation', subBuilder: WorkoutLocation.$_createMessage)
    ..aOM<WorkoutStatsPhone>(41, _omitFieldNames ? '' : 'workoutStatsPhone',
        protoName: 'workoutStatsPhone', subBuilder: WorkoutStatsPhone.$_createMessage)
    ..aOM<WorkoutStatsWatch>(42, _omitFieldNames ? '' : 'workoutStatsWatch',
        protoName: 'workoutStatsWatch', subBuilder: WorkoutStatsWatch.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Health clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Health copyWith(void Function(Health) updates) => super.copyWith((message) => updates(message as Health)) as Health;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Health() / Health.new instead')
  static Health create() => Health._();
  static $pb.GeneratedMessage $_createMessage() => Health._();
  @$core.override
  Health createEmptyInstance() => Health._();
  @$core.pragma('dart2js:noInline')
  static Health getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Health>(Health.$_createMessage);
  static Health? _defaultInstance;

  @$pb.TagNumber(1)
  UserInfo get userInfo => $_getN(0);
  @$pb.TagNumber(1)
  set userInfo(UserInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUserInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  UserInfo ensureUserInfo() => $_ensure(0);

  /// 8, 2 get today | 8, 3 get past
  @$pb.TagNumber(2)
  $core.List<$core.int> get activityRequestFileIds => $_getN(1);
  @$pb.TagNumber(2)
  set activityRequestFileIds($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActivityRequestFileIds() => $_has(1);
  @$pb.TagNumber(2)
  void clearActivityRequestFileIds() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get activitySyncAckFileIds => $_getN(2);
  @$pb.TagNumber(3)
  set activitySyncAckFileIds($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActivitySyncAckFileIds() => $_has(2);
  @$pb.TagNumber(3)
  void clearActivitySyncAckFileIds() => $_clearField(3);

  @$pb.TagNumber(5)
  ActivitySyncRequestToday get activitySyncRequestToday => $_getN(3);
  @$pb.TagNumber(5)
  set activitySyncRequestToday(ActivitySyncRequestToday value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasActivitySyncRequestToday() => $_has(3);
  @$pb.TagNumber(5)
  void clearActivitySyncRequestToday() => $_clearField(5);
  @$pb.TagNumber(5)
  ActivitySyncRequestToday ensureActivitySyncRequestToday() => $_ensure(3);

  @$pb.TagNumber(7)
  SpO2 get spo2 => $_getN(4);
  @$pb.TagNumber(7)
  set spo2(SpO2 value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasSpo2() => $_has(4);
  @$pb.TagNumber(7)
  void clearSpo2() => $_clearField(7);
  @$pb.TagNumber(7)
  SpO2 ensureSpo2() => $_ensure(4);

  @$pb.TagNumber(8)
  HeartRate get heartRate => $_getN(5);
  @$pb.TagNumber(8)
  set heartRate(HeartRate value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHeartRate() => $_has(5);
  @$pb.TagNumber(8)
  void clearHeartRate() => $_clearField(8);
  @$pb.TagNumber(8)
  HeartRate ensureHeartRate() => $_ensure(5);

  /// 8, 12 get | 8, 13 set
  @$pb.TagNumber(9)
  StandingReminder get standingReminder => $_getN(6);
  @$pb.TagNumber(9)
  set standingReminder(StandingReminder value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasStandingReminder() => $_has(6);
  @$pb.TagNumber(9)
  void clearStandingReminder() => $_clearField(9);
  @$pb.TagNumber(9)
  StandingReminder ensureStandingReminder() => $_ensure(6);

  @$pb.TagNumber(10)
  Stress get stress => $_getN(7);
  @$pb.TagNumber(10)
  set stress(Stress value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasStress() => $_has(7);
  @$pb.TagNumber(10)
  void clearStress() => $_clearField(10);
  @$pb.TagNumber(10)
  Stress ensureStress() => $_ensure(7);

  @$pb.TagNumber(13)
  GoalNotification get goalNotification => $_getN(8);
  @$pb.TagNumber(13)
  set goalNotification(GoalNotification value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasGoalNotification() => $_has(8);
  @$pb.TagNumber(13)
  void clearGoalNotification() => $_clearField(13);
  @$pb.TagNumber(13)
  GoalNotification ensureGoalNotification() => $_ensure(8);

  /// 8, 35 get | 8, 36 set
  @$pb.TagNumber(14)
  VitalityScore get vitalityScore => $_getN(9);
  @$pb.TagNumber(14)
  set vitalityScore(VitalityScore value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasVitalityScore() => $_has(9);
  @$pb.TagNumber(14)
  void clearVitalityScore() => $_clearField(14);
  @$pb.TagNumber(14)
  VitalityScore ensureVitalityScore() => $_ensure(9);

  /// 8, 53 -- raw sensor batches (SaA synthetic workout, ~100 Hz, watch -> phone)
  @$pb.TagNumber(15)
  RawSensorBatch get rawSensorBatch => $_getN(10);
  @$pb.TagNumber(15)
  set rawSensorBatch(RawSensorBatch value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasRawSensorBatch() => $_has(10);
  @$pb.TagNumber(15)
  void clearRawSensorBatch() => $_clearField(15);
  @$pb.TagNumber(15)
  RawSensorBatch ensureRawSensorBatch() => $_ensure(10);

  /// 8, 26
  @$pb.TagNumber(20)
  WorkoutStatusWatch get workoutStatusWatch => $_getN(11);
  @$pb.TagNumber(20)
  set workoutStatusWatch(WorkoutStatusWatch value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasWorkoutStatusWatch() => $_has(11);
  @$pb.TagNumber(20)
  void clearWorkoutStatusWatch() => $_clearField(20);
  @$pb.TagNumber(20)
  WorkoutStatusWatch ensureWorkoutStatusWatch() => $_ensure(11);

  /// 8, 29
  @$pb.TagNumber(24)
  WorkoutStatusWatchV2 get workoutStatusWatchV2 => $_getN(12);
  @$pb.TagNumber(24)
  set workoutStatusWatchV2(WorkoutStatusWatchV2 value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasWorkoutStatusWatchV2() => $_has(12);
  @$pb.TagNumber(24)
  void clearWorkoutStatusWatchV2() => $_clearField(24);
  @$pb.TagNumber(24)
  WorkoutStatusWatchV2 ensureWorkoutStatusWatchV2() => $_ensure(12);

  /// 8, 30
  @$pb.TagNumber(25)
  WorkoutOpenWatch get workoutOpenWatch => $_getN(13);
  @$pb.TagNumber(25)
  set workoutOpenWatch(WorkoutOpenWatch value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasWorkoutOpenWatch() => $_has(13);
  @$pb.TagNumber(25)
  void clearWorkoutOpenWatch() => $_clearField(25);
  @$pb.TagNumber(25)
  WorkoutOpenWatch ensureWorkoutOpenWatch() => $_ensure(13);

  @$pb.TagNumber(26)
  WorkoutOpenReply get workoutOpenReply => $_getN(14);
  @$pb.TagNumber(26)
  set workoutOpenReply(WorkoutOpenReply value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasWorkoutOpenReply() => $_has(14);
  @$pb.TagNumber(26)
  void clearWorkoutOpenReply() => $_clearField(26);
  @$pb.TagNumber(26)
  WorkoutOpenReply ensureWorkoutOpenReply() => $_ensure(14);

  /// 7, 43
  @$pb.TagNumber(38)
  GoalsConfig get goalsConfig => $_getN(15);
  @$pb.TagNumber(38)
  set goalsConfig(GoalsConfig value) => $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasGoalsConfig() => $_has(15);
  @$pb.TagNumber(38)
  void clearGoalsConfig() => $_clearField(38);
  @$pb.TagNumber(38)
  GoalsConfig ensureGoalsConfig() => $_ensure(15);

  /// 8,45 enable | 8, 46 disable | 8, 47 periodic
  @$pb.TagNumber(39)
  RealTimeStats get realTimeStats => $_getN(16);
  @$pb.TagNumber(39)
  set realTimeStats(RealTimeStats value) => $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasRealTimeStats() => $_has(16);
  @$pb.TagNumber(39)
  void clearRealTimeStats() => $_clearField(39);
  @$pb.TagNumber(39)
  RealTimeStats ensureRealTimeStats() => $_ensure(16);

  /// 7, 48
  @$pb.TagNumber(40)
  WorkoutLocation get workoutLocation => $_getN(17);
  @$pb.TagNumber(40)
  set workoutLocation(WorkoutLocation value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasWorkoutLocation() => $_has(17);
  @$pb.TagNumber(40)
  void clearWorkoutLocation() => $_clearField(40);
  @$pb.TagNumber(40)
  WorkoutLocation ensureWorkoutLocation() => $_ensure(17);

  /// 8, 49 -- live workout stats, phone -> watch (AstroBox FitnessID.PHONE_SPORT_DATA_V2A)
  @$pb.TagNumber(41)
  WorkoutStatsPhone get workoutStatsPhone => $_getN(18);
  @$pb.TagNumber(41)
  set workoutStatsPhone(WorkoutStatsPhone value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasWorkoutStatsPhone() => $_has(18);
  @$pb.TagNumber(41)
  void clearWorkoutStatsPhone() => $_clearField(41);
  @$pb.TagNumber(41)
  WorkoutStatsPhone ensureWorkoutStatsPhone() => $_ensure(18);

  /// 8, 50 -- live workout stats, watch -> phone (AstroBox FitnessID.WEAR_SPORT_DATA_V2A)
  @$pb.TagNumber(42)
  WorkoutStatsWatch get workoutStatsWatch => $_getN(19);
  @$pb.TagNumber(42)
  set workoutStatsWatch(WorkoutStatsWatch value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasWorkoutStatsWatch() => $_has(19);
  @$pb.TagNumber(42)
  void clearWorkoutStatsWatch() => $_clearField(42);
  @$pb.TagNumber(42)
  WorkoutStatsWatch ensureWorkoutStatsWatch() => $_ensure(19);
}

class UserInfo extends $pb.GeneratedMessage {
  factory UserInfo({
    $core.int? height,
    $core.double? weight,
    $core.int? birthday,
    $core.int? gender,
    $core.int? maxHeartRate,
    $core.int? goalCalories,
    $core.int? goalSteps,
    $core.int? goalStanding,
    $core.int? goalMoving,
  }) {
    final result = UserInfo._();
    if (height != null) result.height = height;
    if (weight != null) result.weight = weight;
    if (birthday != null) result.birthday = birthday;
    if (gender != null) result.gender = gender;
    if (maxHeartRate != null) result.maxHeartRate = maxHeartRate;
    if (goalCalories != null) result.goalCalories = goalCalories;
    if (goalSteps != null) result.goalSteps = goalSteps;
    if (goalStanding != null) result.goalStanding = goalStanding;
    if (goalMoving != null) result.goalMoving = goalMoving;
    return result;
  }

  UserInfo._();

  factory UserInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfo()..mergeFromBuffer(data, registry);
  factory UserInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: UserInfo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..aD(2, _omitFieldNames ? '' : 'weight', fieldType: $pb.PbFieldType.OF)
    ..aI(3, _omitFieldNames ? '' : 'birthday', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'gender', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'maxHeartRate', protoName: 'maxHeartRate', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'goalCalories', protoName: 'goalCalories', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'goalSteps', protoName: 'goalSteps', fieldType: $pb.PbFieldType.OU3)
    ..aI(9, _omitFieldNames ? '' : 'goalStanding', protoName: 'goalStanding', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'goalMoving', protoName: 'goalMoving', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserInfo copyWith(void Function(UserInfo) updates) =>
      super.copyWith((message) => updates(message as UserInfo)) as UserInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserInfo() / UserInfo.new instead')
  static UserInfo create() => UserInfo._();
  static $pb.GeneratedMessage $_createMessage() => UserInfo._();
  @$core.override
  UserInfo createEmptyInstance() => UserInfo._();
  @$core.pragma('dart2js:noInline')
  static UserInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserInfo>(UserInfo.$_createMessage);
  static UserInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get height => $_getIZ(0);
  @$pb.TagNumber(1)
  set height($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHeight() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeight() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get weight => $_getN(1);
  @$pb.TagNumber(2)
  set weight($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeight() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeight() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get birthday => $_getIZ(2);
  @$pb.TagNumber(3)
  set birthday($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBirthday() => $_has(2);
  @$pb.TagNumber(3)
  void clearBirthday() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get gender => $_getIZ(3);
  @$pb.TagNumber(4)
  set gender($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGender() => $_has(3);
  @$pb.TagNumber(4)
  void clearGender() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get maxHeartRate => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxHeartRate($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxHeartRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxHeartRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get goalCalories => $_getIZ(5);
  @$pb.TagNumber(6)
  set goalCalories($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGoalCalories() => $_has(5);
  @$pb.TagNumber(6)
  void clearGoalCalories() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get goalSteps => $_getIZ(6);
  @$pb.TagNumber(7)
  set goalSteps($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGoalSteps() => $_has(6);
  @$pb.TagNumber(7)
  void clearGoalSteps() => $_clearField(7);

  @$pb.TagNumber(9)
  $core.int get goalStanding => $_getIZ(7);
  @$pb.TagNumber(9)
  set goalStanding($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(9)
  $core.bool hasGoalStanding() => $_has(7);
  @$pb.TagNumber(9)
  void clearGoalStanding() => $_clearField(9);

  @$pb.TagNumber(11)
  $core.int get goalMoving => $_getIZ(8);
  @$pb.TagNumber(11)
  set goalMoving($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(11)
  $core.bool hasGoalMoving() => $_has(8);
  @$pb.TagNumber(11)
  void clearGoalMoving() => $_clearField(11);
}

class ActivitySyncRequestToday extends $pb.GeneratedMessage {
  factory ActivitySyncRequestToday({
    $core.int? unknown1,
  }) {
    final result = ActivitySyncRequestToday._();
    if (unknown1 != null) result.unknown1 = unknown1;
    return result;
  }

  ActivitySyncRequestToday._();

  factory ActivitySyncRequestToday.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActivitySyncRequestToday()..mergeFromBuffer(data, registry);
  factory ActivitySyncRequestToday.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActivitySyncRequestToday()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ActivitySyncRequestToday',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ActivitySyncRequestToday.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActivitySyncRequestToday clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActivitySyncRequestToday copyWith(void Function(ActivitySyncRequestToday) updates) =>
      super.copyWith((message) => updates(message as ActivitySyncRequestToday)) as ActivitySyncRequestToday;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ActivitySyncRequestToday() / ActivitySyncRequestToday.new instead')
  static ActivitySyncRequestToday create() => ActivitySyncRequestToday._();
  static $pb.GeneratedMessage $_createMessage() => ActivitySyncRequestToday._();
  @$core.override
  ActivitySyncRequestToday createEmptyInstance() => ActivitySyncRequestToday._();
  @$core.pragma('dart2js:noInline')
  static ActivitySyncRequestToday getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ActivitySyncRequestToday>(ActivitySyncRequestToday.$_createMessage);
  static ActivitySyncRequestToday? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);
}

class SpO2 extends $pb.GeneratedMessage {
  factory SpO2({
    $core.int? allDayCapable,
    Spo2Mode? mode,
    $core.int? interval,
    Spo2AlarmLow? alarmLow,
  }) {
    final result = SpO2._();
    if (allDayCapable != null) result.allDayCapable = allDayCapable;
    if (mode != null) result.mode = mode;
    if (interval != null) result.interval = interval;
    if (alarmLow != null) result.alarmLow = alarmLow;
    return result;
  }

  SpO2._();

  factory SpO2.fromBuffer($core.List<$core.int> data, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SpO2()..mergeFromBuffer(data, registry);
  factory SpO2.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SpO2()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpO2',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: SpO2.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'allDayCapable', protoName: 'allDayCapable', fieldType: $pb.PbFieldType.OU3)
    ..aE<Spo2Mode>(2, _omitFieldNames ? '' : 'mode', enumValues: Spo2Mode.values)
    ..aI(3, _omitFieldNames ? '' : 'interval', fieldType: $pb.PbFieldType.OU3)
    ..aOM<Spo2AlarmLow>(4, _omitFieldNames ? '' : 'alarmLow',
        protoName: 'alarmLow', subBuilder: Spo2AlarmLow.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpO2 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpO2 copyWith(void Function(SpO2) updates) => super.copyWith((message) => updates(message as SpO2)) as SpO2;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SpO2() / SpO2.new instead')
  static SpO2 create() => SpO2._();
  static $pb.GeneratedMessage $_createMessage() => SpO2._();
  @$core.override
  SpO2 createEmptyInstance() => SpO2._();
  @$core.pragma('dart2js:noInline')
  static SpO2 getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpO2>(SpO2.$_createMessage);
  static SpO2? _defaultInstance;

  /// 1 when the watch offers SPO2_MODE_ALL_DAY
  @$pb.TagNumber(1)
  $core.int get allDayCapable => $_getIZ(0);
  @$pb.TagNumber(1)
  set allDayCapable($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAllDayCapable() => $_has(0);
  @$pb.TagNumber(1)
  void clearAllDayCapable() => $_clearField(1);

  /// Off and sleep-only are always valid. A watch that reports interval 0
  /// shows a plain on/off switch for all-day instead of a mode choice, so
  /// a band left in sleep-only looks off on its own screen.
  @$pb.TagNumber(2)
  Spo2Mode get mode => $_getN(1);
  @$pb.TagNumber(2)
  set mode(Spo2Mode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get interval => $_getIZ(2);
  @$pb.TagNumber(3)
  set interval($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInterval() => $_has(2);
  @$pb.TagNumber(3)
  void clearInterval() => $_clearField(3);

  @$pb.TagNumber(4)
  Spo2AlarmLow get alarmLow => $_getN(3);
  @$pb.TagNumber(4)
  set alarmLow(Spo2AlarmLow value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAlarmLow() => $_has(3);
  @$pb.TagNumber(4)
  void clearAlarmLow() => $_clearField(4);
  @$pb.TagNumber(4)
  Spo2AlarmLow ensureAlarmLow() => $_ensure(3);
}

class Spo2AlarmLow extends $pb.GeneratedMessage {
  factory Spo2AlarmLow({
    $core.bool? alarmLowEnabled,
    $core.int? alarmLowThreshold,
  }) {
    final result = Spo2AlarmLow._();
    if (alarmLowEnabled != null) result.alarmLowEnabled = alarmLowEnabled;
    if (alarmLowThreshold != null) result.alarmLowThreshold = alarmLowThreshold;
    return result;
  }

  Spo2AlarmLow._();

  factory Spo2AlarmLow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Spo2AlarmLow()..mergeFromBuffer(data, registry);
  factory Spo2AlarmLow.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Spo2AlarmLow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Spo2AlarmLow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Spo2AlarmLow.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'alarmLowEnabled', protoName: 'alarmLowEnabled')
    ..aI(2, _omitFieldNames ? '' : 'alarmLowThreshold', protoName: 'alarmLowThreshold', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Spo2AlarmLow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Spo2AlarmLow copyWith(void Function(Spo2AlarmLow) updates) =>
      super.copyWith((message) => updates(message as Spo2AlarmLow)) as Spo2AlarmLow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Spo2AlarmLow() / Spo2AlarmLow.new instead')
  static Spo2AlarmLow create() => Spo2AlarmLow._();
  static $pb.GeneratedMessage $_createMessage() => Spo2AlarmLow._();
  @$core.override
  Spo2AlarmLow createEmptyInstance() => Spo2AlarmLow._();
  @$core.pragma('dart2js:noInline')
  static Spo2AlarmLow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Spo2AlarmLow>(Spo2AlarmLow.$_createMessage);
  static Spo2AlarmLow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get alarmLowEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set alarmLowEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAlarmLowEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearAlarmLowEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get alarmLowThreshold => $_getIZ(1);
  @$pb.TagNumber(2)
  set alarmLowThreshold($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAlarmLowThreshold() => $_has(1);
  @$pb.TagNumber(2)
  void clearAlarmLowThreshold() => $_clearField(2);
}

class HeartRate extends $pb.GeneratedMessage {
  factory HeartRate({
    $core.bool? disabled,
    $core.int? interval,
    $core.bool? alarmHighEnabled,
    $core.int? alarmHighThreshold,
    AdvancedMonitoring? advancedMonitoring,
    $core.int? unknown7,
    HeartRateAlarmLow? heartRateAlarmLow,
    $core.int? breathingScore,
    $core.int? irregularRhythmAlert,
    $core.int? sleepRespiratoryRate,
  }) {
    final result = HeartRate._();
    if (disabled != null) result.disabled = disabled;
    if (interval != null) result.interval = interval;
    if (alarmHighEnabled != null) result.alarmHighEnabled = alarmHighEnabled;
    if (alarmHighThreshold != null) result.alarmHighThreshold = alarmHighThreshold;
    if (advancedMonitoring != null) result.advancedMonitoring = advancedMonitoring;
    if (unknown7 != null) result.unknown7 = unknown7;
    if (heartRateAlarmLow != null) result.heartRateAlarmLow = heartRateAlarmLow;
    if (breathingScore != null) result.breathingScore = breathingScore;
    if (irregularRhythmAlert != null) result.irregularRhythmAlert = irregularRhythmAlert;
    if (sleepRespiratoryRate != null) result.sleepRespiratoryRate = sleepRespiratoryRate;
    return result;
  }

  HeartRate._();

  factory HeartRate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartRate()..mergeFromBuffer(data, registry);
  factory HeartRate.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartRate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'HeartRate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: HeartRate.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'disabled')
    ..aI(2, _omitFieldNames ? '' : 'interval', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'alarmHighEnabled', protoName: 'alarmHighEnabled')
    ..aI(4, _omitFieldNames ? '' : 'alarmHighThreshold',
        protoName: 'alarmHighThreshold', fieldType: $pb.PbFieldType.OU3)
    ..aOM<AdvancedMonitoring>(5, _omitFieldNames ? '' : 'advancedMonitoring',
        protoName: 'advancedMonitoring', subBuilder: AdvancedMonitoring.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'unknown7', fieldType: $pb.PbFieldType.OU3)
    ..aOM<HeartRateAlarmLow>(8, _omitFieldNames ? '' : 'heartRateAlarmLow',
        protoName: 'heartRateAlarmLow', subBuilder: HeartRateAlarmLow.$_createMessage)
    ..aI(9, _omitFieldNames ? '' : 'breathingScore', protoName: 'breathingScore', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'irregularRhythmAlert',
        protoName: 'irregularRhythmAlert', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'sleepRespiratoryRate',
        protoName: 'sleepRespiratoryRate', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartRate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartRate copyWith(void Function(HeartRate) updates) =>
      super.copyWith((message) => updates(message as HeartRate)) as HeartRate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HeartRate() / HeartRate.new instead')
  static HeartRate create() => HeartRate._();
  static $pb.GeneratedMessage $_createMessage() => HeartRate._();
  @$core.override
  HeartRate createEmptyInstance() => HeartRate._();
  @$core.pragma('dart2js:noInline')
  static HeartRate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HeartRate>(HeartRate.$_createMessage);
  static HeartRate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get disabled => $_getBF(0);
  @$pb.TagNumber(1)
  set disabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDisabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get interval => $_getIZ(1);
  @$pb.TagNumber(2)
  set interval($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInterval() => $_has(1);
  @$pb.TagNumber(2)
  void clearInterval() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get alarmHighEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set alarmHighEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAlarmHighEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearAlarmHighEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get alarmHighThreshold => $_getIZ(3);
  @$pb.TagNumber(4)
  set alarmHighThreshold($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAlarmHighThreshold() => $_has(3);
  @$pb.TagNumber(4)
  void clearAlarmHighThreshold() => $_clearField(4);

  @$pb.TagNumber(5)
  AdvancedMonitoring get advancedMonitoring => $_getN(4);
  @$pb.TagNumber(5)
  set advancedMonitoring(AdvancedMonitoring value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAdvancedMonitoring() => $_has(4);
  @$pb.TagNumber(5)
  void clearAdvancedMonitoring() => $_clearField(5);
  @$pb.TagNumber(5)
  AdvancedMonitoring ensureAdvancedMonitoring() => $_ensure(4);

  @$pb.TagNumber(7)
  $core.int get unknown7 => $_getIZ(5);
  @$pb.TagNumber(7)
  set unknown7($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(7)
  $core.bool hasUnknown7() => $_has(5);
  @$pb.TagNumber(7)
  void clearUnknown7() => $_clearField(7);

  @$pb.TagNumber(8)
  HeartRateAlarmLow get heartRateAlarmLow => $_getN(6);
  @$pb.TagNumber(8)
  set heartRateAlarmLow(HeartRateAlarmLow value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHeartRateAlarmLow() => $_has(6);
  @$pb.TagNumber(8)
  void clearHeartRateAlarmLow() => $_clearField(8);
  @$pb.TagNumber(8)
  HeartRateAlarmLow ensureHeartRateAlarmLow() => $_ensure(6);

  @$pb.TagNumber(9)
  $core.int get breathingScore => $_getIZ(7);
  @$pb.TagNumber(9)
  set breathingScore($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(9)
  $core.bool hasBreathingScore() => $_has(7);
  @$pb.TagNumber(9)
  void clearBreathingScore() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get irregularRhythmAlert => $_getIZ(8);
  @$pb.TagNumber(10)
  set irregularRhythmAlert($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(10)
  $core.bool hasIrregularRhythmAlert() => $_has(8);
  @$pb.TagNumber(10)
  void clearIrregularRhythmAlert() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get sleepRespiratoryRate => $_getIZ(9);
  @$pb.TagNumber(11)
  set sleepRespiratoryRate($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(11)
  $core.bool hasSleepRespiratoryRate() => $_has(9);
  @$pb.TagNumber(11)
  void clearSleepRespiratoryRate() => $_clearField(11);
}

class AdvancedMonitoring extends $pb.GeneratedMessage {
  factory AdvancedMonitoring({
    $core.bool? enabled,
  }) {
    final result = AdvancedMonitoring._();
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  AdvancedMonitoring._();

  factory AdvancedMonitoring.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AdvancedMonitoring()..mergeFromBuffer(data, registry);
  factory AdvancedMonitoring.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AdvancedMonitoring()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AdvancedMonitoring',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: AdvancedMonitoring.$_createMessage)
    ..a<$core.bool>(1, _omitFieldNames ? '' : 'enabled', $pb.PbFieldType.QB);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AdvancedMonitoring clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AdvancedMonitoring copyWith(void Function(AdvancedMonitoring) updates) =>
      super.copyWith((message) => updates(message as AdvancedMonitoring)) as AdvancedMonitoring;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AdvancedMonitoring() / AdvancedMonitoring.new instead')
  static AdvancedMonitoring create() => AdvancedMonitoring._();
  static $pb.GeneratedMessage $_createMessage() => AdvancedMonitoring._();
  @$core.override
  AdvancedMonitoring createEmptyInstance() => AdvancedMonitoring._();
  @$core.pragma('dart2js:noInline')
  static AdvancedMonitoring getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AdvancedMonitoring>(AdvancedMonitoring.$_createMessage);
  static AdvancedMonitoring? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);
}

class HeartRateAlarmLow extends $pb.GeneratedMessage {
  factory HeartRateAlarmLow({
    $core.bool? alarmLowEnabled,
    $core.int? alarmLowThreshold,
  }) {
    final result = HeartRateAlarmLow._();
    if (alarmLowEnabled != null) result.alarmLowEnabled = alarmLowEnabled;
    if (alarmLowThreshold != null) result.alarmLowThreshold = alarmLowThreshold;
    return result;
  }

  HeartRateAlarmLow._();

  factory HeartRateAlarmLow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartRateAlarmLow()..mergeFromBuffer(data, registry);
  factory HeartRateAlarmLow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HeartRateAlarmLow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'HeartRateAlarmLow',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: HeartRateAlarmLow.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'alarmLowEnabled', protoName: 'alarmLowEnabled')
    ..aI(2, _omitFieldNames ? '' : 'alarmLowThreshold', protoName: 'alarmLowThreshold', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartRateAlarmLow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartRateAlarmLow copyWith(void Function(HeartRateAlarmLow) updates) =>
      super.copyWith((message) => updates(message as HeartRateAlarmLow)) as HeartRateAlarmLow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HeartRateAlarmLow() / HeartRateAlarmLow.new instead')
  static HeartRateAlarmLow create() => HeartRateAlarmLow._();
  static $pb.GeneratedMessage $_createMessage() => HeartRateAlarmLow._();
  @$core.override
  HeartRateAlarmLow createEmptyInstance() => HeartRateAlarmLow._();
  @$core.pragma('dart2js:noInline')
  static HeartRateAlarmLow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HeartRateAlarmLow>(HeartRateAlarmLow.$_createMessage);
  static HeartRateAlarmLow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get alarmLowEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set alarmLowEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAlarmLowEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearAlarmLowEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get alarmLowThreshold => $_getIZ(1);
  @$pb.TagNumber(2)
  set alarmLowThreshold($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAlarmLowThreshold() => $_has(1);
  @$pb.TagNumber(2)
  void clearAlarmLowThreshold() => $_clearField(2);
}

class StandingReminder extends $pb.GeneratedMessage {
  factory StandingReminder({
    $core.bool? enabled,
    $0.HourMinute? start,
    $0.HourMinute? end,
    $core.bool? dnd,
    $0.HourMinute? dndStart,
    $0.HourMinute? dndEnd,
  }) {
    final result = StandingReminder._();
    if (enabled != null) result.enabled = enabled;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    if (dnd != null) result.dnd = dnd;
    if (dndStart != null) result.dndStart = dndStart;
    if (dndEnd != null) result.dndEnd = dndEnd;
    return result;
  }

  StandingReminder._();

  factory StandingReminder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StandingReminder()..mergeFromBuffer(data, registry);
  factory StandingReminder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StandingReminder()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StandingReminder',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: StandingReminder.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOM<$0.HourMinute>(2, _omitFieldNames ? '' : 'start', subBuilder: $0.HourMinute.$_createMessage)
    ..aOM<$0.HourMinute>(3, _omitFieldNames ? '' : 'end', subBuilder: $0.HourMinute.$_createMessage)
    ..aOB(4, _omitFieldNames ? '' : 'dnd')
    ..aOM<$0.HourMinute>(6, _omitFieldNames ? '' : 'dndStart',
        protoName: 'dndStart', subBuilder: $0.HourMinute.$_createMessage)
    ..aOM<$0.HourMinute>(7, _omitFieldNames ? '' : 'dndEnd',
        protoName: 'dndEnd', subBuilder: $0.HourMinute.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StandingReminder clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StandingReminder copyWith(void Function(StandingReminder) updates) =>
      super.copyWith((message) => updates(message as StandingReminder)) as StandingReminder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StandingReminder() / StandingReminder.new instead')
  static StandingReminder create() => StandingReminder._();
  static $pb.GeneratedMessage $_createMessage() => StandingReminder._();
  @$core.override
  StandingReminder createEmptyInstance() => StandingReminder._();
  @$core.pragma('dart2js:noInline')
  static StandingReminder getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StandingReminder>(StandingReminder.$_createMessage);
  static StandingReminder? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.HourMinute get start => $_getN(1);
  @$pb.TagNumber(2)
  set start($0.HourMinute value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStart() => $_has(1);
  @$pb.TagNumber(2)
  void clearStart() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.HourMinute ensureStart() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.HourMinute get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($0.HourMinute value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.HourMinute ensureEnd() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.bool get dnd => $_getBF(3);
  @$pb.TagNumber(4)
  set dnd($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearDnd() => $_clearField(4);

  @$pb.TagNumber(6)
  $0.HourMinute get dndStart => $_getN(4);
  @$pb.TagNumber(6)
  set dndStart($0.HourMinute value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasDndStart() => $_has(4);
  @$pb.TagNumber(6)
  void clearDndStart() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.HourMinute ensureDndStart() => $_ensure(4);

  @$pb.TagNumber(7)
  $0.HourMinute get dndEnd => $_getN(5);
  @$pb.TagNumber(7)
  set dndEnd($0.HourMinute value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasDndEnd() => $_has(5);
  @$pb.TagNumber(7)
  void clearDndEnd() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.HourMinute ensureDndEnd() => $_ensure(5);
}

class Stress extends $pb.GeneratedMessage {
  factory Stress({
    $core.bool? allDayTracking,
    RelaxReminder? relaxReminder,
  }) {
    final result = Stress._();
    if (allDayTracking != null) result.allDayTracking = allDayTracking;
    if (relaxReminder != null) result.relaxReminder = relaxReminder;
    return result;
  }

  Stress._();

  factory Stress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Stress()..mergeFromBuffer(data, registry);
  factory Stress.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Stress()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Stress',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Stress.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'allDayTracking', protoName: 'allDayTracking')
    ..aOM<RelaxReminder>(2, _omitFieldNames ? '' : 'relaxReminder',
        protoName: 'relaxReminder', subBuilder: RelaxReminder.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stress clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stress copyWith(void Function(Stress) updates) => super.copyWith((message) => updates(message as Stress)) as Stress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Stress() / Stress.new instead')
  static Stress create() => Stress._();
  static $pb.GeneratedMessage $_createMessage() => Stress._();
  @$core.override
  Stress createEmptyInstance() => Stress._();
  @$core.pragma('dart2js:noInline')
  static Stress getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Stress>(Stress.$_createMessage);
  static Stress? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get allDayTracking => $_getBF(0);
  @$pb.TagNumber(1)
  set allDayTracking($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAllDayTracking() => $_has(0);
  @$pb.TagNumber(1)
  void clearAllDayTracking() => $_clearField(1);

  @$pb.TagNumber(2)
  RelaxReminder get relaxReminder => $_getN(1);
  @$pb.TagNumber(2)
  set relaxReminder(RelaxReminder value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRelaxReminder() => $_has(1);
  @$pb.TagNumber(2)
  void clearRelaxReminder() => $_clearField(2);
  @$pb.TagNumber(2)
  RelaxReminder ensureRelaxReminder() => $_ensure(1);
}

class GoalNotification extends $pb.GeneratedMessage {
  factory GoalNotification({
    $core.bool? enabled,
    $core.int? unknown2,
  }) {
    final result = GoalNotification._();
    if (enabled != null) result.enabled = enabled;
    if (unknown2 != null) result.unknown2 = unknown2;
    return result;
  }

  GoalNotification._();

  factory GoalNotification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GoalNotification()..mergeFromBuffer(data, registry);
  factory GoalNotification.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GoalNotification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GoalNotification',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: GoalNotification.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GoalNotification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GoalNotification copyWith(void Function(GoalNotification) updates) =>
      super.copyWith((message) => updates(message as GoalNotification)) as GoalNotification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GoalNotification() / GoalNotification.new instead')
  static GoalNotification create() => GoalNotification._();
  static $pb.GeneratedMessage $_createMessage() => GoalNotification._();
  @$core.override
  GoalNotification createEmptyInstance() => GoalNotification._();
  @$core.pragma('dart2js:noInline')
  static GoalNotification getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GoalNotification>(GoalNotification.$_createMessage);
  static GoalNotification? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);
}

class RelaxReminder extends $pb.GeneratedMessage {
  factory RelaxReminder({
    $core.bool? enabled,
    $core.int? unknown2,
  }) {
    final result = RelaxReminder._();
    if (enabled != null) result.enabled = enabled;
    if (unknown2 != null) result.unknown2 = unknown2;
    return result;
  }

  RelaxReminder._();

  factory RelaxReminder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RelaxReminder()..mergeFromBuffer(data, registry);
  factory RelaxReminder.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RelaxReminder()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RelaxReminder',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RelaxReminder.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RelaxReminder clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RelaxReminder copyWith(void Function(RelaxReminder) updates) =>
      super.copyWith((message) => updates(message as RelaxReminder)) as RelaxReminder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RelaxReminder() / RelaxReminder.new instead')
  static RelaxReminder create() => RelaxReminder._();
  static $pb.GeneratedMessage $_createMessage() => RelaxReminder._();
  @$core.override
  RelaxReminder createEmptyInstance() => RelaxReminder._();
  @$core.pragma('dart2js:noInline')
  static RelaxReminder getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RelaxReminder>(RelaxReminder.$_createMessage);
  static RelaxReminder? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);
}

class VitalityScore extends $pb.GeneratedMessage {
  factory VitalityScore({
    $core.bool? sevenDay,
    $core.bool? dailyProgress,
  }) {
    final result = VitalityScore._();
    if (sevenDay != null) result.sevenDay = sevenDay;
    if (dailyProgress != null) result.dailyProgress = dailyProgress;
    return result;
  }

  VitalityScore._();

  factory VitalityScore.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VitalityScore()..mergeFromBuffer(data, registry);
  factory VitalityScore.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VitalityScore()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VitalityScore',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VitalityScore.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'sevenDay', protoName: 'sevenDay')
    ..aOB(2, _omitFieldNames ? '' : 'dailyProgress', protoName: 'dailyProgress')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VitalityScore clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VitalityScore copyWith(void Function(VitalityScore) updates) =>
      super.copyWith((message) => updates(message as VitalityScore)) as VitalityScore;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VitalityScore() / VitalityScore.new instead')
  static VitalityScore create() => VitalityScore._();
  static $pb.GeneratedMessage $_createMessage() => VitalityScore._();
  @$core.override
  VitalityScore createEmptyInstance() => VitalityScore._();
  @$core.pragma('dart2js:noInline')
  static VitalityScore getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VitalityScore>(VitalityScore.$_createMessage);
  static VitalityScore? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get sevenDay => $_getBF(0);
  @$pb.TagNumber(1)
  set sevenDay($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSevenDay() => $_has(0);
  @$pb.TagNumber(1)
  void clearSevenDay() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get dailyProgress => $_getBF(1);
  @$pb.TagNumber(2)
  set dailyProgress($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDailyProgress() => $_has(1);
  @$pb.TagNumber(2)
  void clearDailyProgress() => $_clearField(2);
}

class WorkoutStatusWatch extends $pb.GeneratedMessage {
  factory WorkoutStatusWatch({
    $core.int? timestamp,
    WorkoutStatusWatchSport? sportInfo,
    $core.int? sport,
    $core.int? status,
    $core.List<$core.int>? activityFileIds,
    $core.int? supportedVersions,
    $core.int? unknown10,
  }) {
    final result = WorkoutStatusWatch._();
    if (timestamp != null) result.timestamp = timestamp;
    if (sportInfo != null) result.sportInfo = sportInfo;
    if (sport != null) result.sport = sport;
    if (status != null) result.status = status;
    if (activityFileIds != null) result.activityFileIds = activityFileIds;
    if (supportedVersions != null) result.supportedVersions = supportedVersions;
    if (unknown10 != null) result.unknown10 = unknown10;
    return result;
  }

  WorkoutStatusWatch._();

  factory WorkoutStatusWatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatch()..mergeFromBuffer(data, registry);
  factory WorkoutStatusWatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatusWatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatusWatch.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'timestamp', fieldType: $pb.PbFieldType.OU3)
    ..aOM<WorkoutStatusWatchSport>(2, _omitFieldNames ? '' : 'sportInfo',
        protoName: 'sportInfo', subBuilder: WorkoutStatusWatchSport.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'sport', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(5, _omitFieldNames ? '' : 'activityFileIds', $pb.PbFieldType.OY,
        protoName: 'activityFileIds')
    ..aI(6, _omitFieldNames ? '' : 'supportedVersions', protoName: 'supportedVersions', fieldType: $pb.PbFieldType.OU3)
    ..aI(10, _omitFieldNames ? '' : 'unknown10', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatch copyWith(void Function(WorkoutStatusWatch) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatusWatch)) as WorkoutStatusWatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatusWatch() / WorkoutStatusWatch.new instead')
  static WorkoutStatusWatch create() => WorkoutStatusWatch._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatusWatch._();
  @$core.override
  WorkoutStatusWatch createEmptyInstance() => WorkoutStatusWatch._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatusWatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutStatusWatch>(WorkoutStatusWatch.$_createMessage);
  static WorkoutStatusWatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get timestamp => $_getIZ(0);
  @$pb.TagNumber(1)
  set timestamp($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  WorkoutStatusWatchSport get sportInfo => $_getN(1);
  @$pb.TagNumber(2)
  set sportInfo(WorkoutStatusWatchSport value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSportInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearSportInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  WorkoutStatusWatchSport ensureSportInfo() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get sport => $_getIZ(2);
  @$pb.TagNumber(3)
  set sport($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSport() => $_has(2);
  @$pb.TagNumber(3)
  void clearSport() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get status => $_getIZ(3);
  @$pb.TagNumber(4)
  set status($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get activityFileIds => $_getN(4);
  @$pb.TagNumber(5)
  set activityFileIds($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActivityFileIds() => $_has(4);
  @$pb.TagNumber(5)
  void clearActivityFileIds() => $_clearField(5);

  /// The protocol versions the phone accepts, answering supportedVersions in WorkoutOpenWatch.
  @$pb.TagNumber(6)
  $core.int get supportedVersions => $_getIZ(5);
  @$pb.TagNumber(6)
  set supportedVersions($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSupportedVersions() => $_has(5);
  @$pb.TagNumber(6)
  void clearSupportedVersions() => $_clearField(6);

  @$pb.TagNumber(10)
  $core.int get unknown10 => $_getIZ(6);
  @$pb.TagNumber(10)
  set unknown10($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(10)
  $core.bool hasUnknown10() => $_has(6);
  @$pb.TagNumber(10)
  void clearUnknown10() => $_clearField(10);
}

class WorkoutStatusWatchSport extends $pb.GeneratedMessage {
  factory WorkoutStatusWatchSport({
    $core.int? tzOffsetQuarterHours,
  }) {
    final result = WorkoutStatusWatchSport._();
    if (tzOffsetQuarterHours != null) result.tzOffsetQuarterHours = tzOffsetQuarterHours;
    return result;
  }

  WorkoutStatusWatchSport._();

  factory WorkoutStatusWatchSport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchSport()..mergeFromBuffer(data, registry);
  factory WorkoutStatusWatchSport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchSport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatusWatchSport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatusWatchSport.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'tzOffsetQuarterHours',
        protoName: 'tzOffsetQuarterHours', fieldType: $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchSport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchSport copyWith(void Function(WorkoutStatusWatchSport) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatusWatchSport)) as WorkoutStatusWatchSport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatusWatchSport() / WorkoutStatusWatchSport.new instead')
  static WorkoutStatusWatchSport create() => WorkoutStatusWatchSport._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatusWatchSport._();
  @$core.override
  WorkoutStatusWatchSport createEmptyInstance() => WorkoutStatusWatchSport._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatusWatchSport getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkoutStatusWatchSport>(WorkoutStatusWatchSport.$_createMessage);
  static WorkoutStatusWatchSport? _defaultInstance;

  /// Local UTC offset in quarter-hour units, DST included. Zigzag encoded, like TimeZone in
  /// wear_common.proto.
  @$pb.TagNumber(1)
  $core.int get tzOffsetQuarterHours => $_getIZ(0);
  @$pb.TagNumber(1)
  set tzOffsetQuarterHours($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTzOffsetQuarterHours() => $_has(0);
  @$pb.TagNumber(1)
  void clearTzOffsetQuarterHours() => $_clearField(1);
}

/// The watch asks the phone to confirm a workout it is about to open.
class WorkoutOpenWatch extends $pb.GeneratedMessage {
  factory WorkoutOpenWatch({
    $core.int? sport,
    $core.int? supportedVersions,
    $core.int? mainSport,
  }) {
    final result = WorkoutOpenWatch._();
    if (sport != null) result.sport = sport;
    if (supportedVersions != null) result.supportedVersions = supportedVersions;
    if (mainSport != null) result.mainSport = mainSport;
    return result;
  }

  WorkoutOpenWatch._();

  factory WorkoutOpenWatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutOpenWatch()..mergeFromBuffer(data, registry);
  factory WorkoutOpenWatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutOpenWatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutOpenWatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutOpenWatch.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'sport', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'supportedVersions', protoName: 'supportedVersions', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'mainSport', protoName: 'mainSport', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutOpenWatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutOpenWatch copyWith(void Function(WorkoutOpenWatch) updates) =>
      super.copyWith((message) => updates(message as WorkoutOpenWatch)) as WorkoutOpenWatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutOpenWatch() / WorkoutOpenWatch.new instead')
  static WorkoutOpenWatch create() => WorkoutOpenWatch._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutOpenWatch._();
  @$core.override
  WorkoutOpenWatch createEmptyInstance() => WorkoutOpenWatch._();
  @$core.pragma('dart2js:noInline')
  static WorkoutOpenWatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutOpenWatch>(WorkoutOpenWatch.$_createMessage);
  static WorkoutOpenWatch? _defaultInstance;

  /// 1 outdoor running, 2 walking, 3 hiking, 4 trekking, 5 trail run, 6 outdoor cycling
  @$pb.TagNumber(1)
  $core.int get sport => $_getIZ(0);
  @$pb.TagNumber(1)
  set sport($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSport() => $_has(0);
  @$pb.TagNumber(1)
  void clearSport() => $_clearField(1);

  /// The protocol versions the watch accepts for this workout.
  @$pb.TagNumber(2)
  $core.int get supportedVersions => $_getIZ(1);
  @$pb.TagNumber(2)
  set supportedVersions($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSupportedVersions() => $_has(1);
  @$pb.TagNumber(2)
  void clearSupportedVersions() => $_clearField(2);

  /// The sport this one belongs to within a multi-sport session, equal to sport otherwise.
  @$pb.TagNumber(3)
  $core.int get mainSport => $_getIZ(2);
  @$pb.TagNumber(3)
  set mainSport($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMainSport() => $_has(2);
  @$pb.TagNumber(3)
  void clearMainSport() => $_clearField(3);
}

/// The watch does not open the workout until this arrives.
class WorkoutOpenReply extends $pb.GeneratedMessage {
  factory WorkoutOpenReply({
    $core.int? code,
    $core.int? selectedVersion,
    $core.int? gpsAccuracy,
  }) {
    final result = WorkoutOpenReply._();
    if (code != null) result.code = code;
    if (selectedVersion != null) result.selectedVersion = selectedVersion;
    if (gpsAccuracy != null) result.gpsAccuracy = gpsAccuracy;
    return result;
  }

  WorkoutOpenReply._();

  factory WorkoutOpenReply.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutOpenReply()..mergeFromBuffer(data, registry);
  factory WorkoutOpenReply.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutOpenReply()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutOpenReply',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutOpenReply.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'code', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'selectedVersion', protoName: 'selectedVersion', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'gpsAccuracy', protoName: 'gpsAccuracy', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutOpenReply clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutOpenReply copyWith(void Function(WorkoutOpenReply) updates) =>
      super.copyWith((message) => updates(message as WorkoutOpenReply)) as WorkoutOpenReply;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutOpenReply() / WorkoutOpenReply.new instead')
  static WorkoutOpenReply create() => WorkoutOpenReply._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutOpenReply._();
  @$core.override
  WorkoutOpenReply createEmptyInstance() => WorkoutOpenReply._();
  @$core.pragma('dart2js:noInline')
  static WorkoutOpenReply getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutOpenReply>(WorkoutOpenReply.$_createMessage);
  static WorkoutOpenReply? _defaultInstance;

  /// 0 ok, 1 busy, 2 sport type mismatch, 3 no permission, 4 sport unsupported,
  /// 5 insufficient location accuracy, 6 charging, 7 low battery, 8 version unsupported,
  /// 9 wear mode mismatch, 10 unknown
  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  /// One of the versions the watch offered in supportedVersions.
  @$pb.TagNumber(2)
  $core.int get selectedVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set selectedVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSelectedVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectedVersion() => $_clearField(2);

  /// Accuracy of the location the phone will supply: 0 low or none, 1 medium, 2 high, 10 unknown.
  @$pb.TagNumber(3)
  $core.int get gpsAccuracy => $_getIZ(2);
  @$pb.TagNumber(3)
  set gpsAccuracy($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGpsAccuracy() => $_has(2);
  @$pb.TagNumber(3)
  void clearGpsAccuracy() => $_clearField(3);
}

class GoalsConfig extends $pb.GeneratedMessage {
  factory GoalsConfig({
    $core.Iterable<Goal>? currentGoals,
    $core.Iterable<Goal>? supportedGoals,
  }) {
    final result = GoalsConfig._();
    if (currentGoals != null) result.currentGoals.addAll(currentGoals);
    if (supportedGoals != null) result.supportedGoals.addAll(supportedGoals);
    return result;
  }

  GoalsConfig._();

  factory GoalsConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GoalsConfig()..mergeFromBuffer(data, registry);
  factory GoalsConfig.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GoalsConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GoalsConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: GoalsConfig.$_createMessage)
    ..pPM<Goal>(1, _omitFieldNames ? '' : 'currentGoals', protoName: 'currentGoals', subBuilder: Goal.$_createMessage)
    ..pPM<Goal>(2, _omitFieldNames ? '' : 'supportedGoals',
        protoName: 'supportedGoals', subBuilder: Goal.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GoalsConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GoalsConfig copyWith(void Function(GoalsConfig) updates) =>
      super.copyWith((message) => updates(message as GoalsConfig)) as GoalsConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GoalsConfig() / GoalsConfig.new instead')
  static GoalsConfig create() => GoalsConfig._();
  static $pb.GeneratedMessage $_createMessage() => GoalsConfig._();
  @$core.override
  GoalsConfig createEmptyInstance() => GoalsConfig._();
  @$core.pragma('dart2js:noInline')
  static GoalsConfig getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GoalsConfig>(GoalsConfig.$_createMessage);
  static GoalsConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Goal> get currentGoals => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<Goal> get supportedGoals => $_getList(1);
}

class Goal extends $pb.GeneratedMessage {
  factory Goal({
    $core.int? id,
  }) {
    final result = Goal._();
    if (id != null) result.id = id;
    return result;
  }

  Goal._();

  factory Goal.fromBuffer($core.List<$core.int> data, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Goal()..mergeFromBuffer(data, registry);
  factory Goal.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Goal()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Goal',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Goal.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Goal clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Goal copyWith(void Function(Goal) updates) => super.copyWith((message) => updates(message as Goal)) as Goal;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Goal() / Goal.new instead')
  static Goal create() => Goal._();
  static $pb.GeneratedMessage $_createMessage() => Goal._();
  @$core.override
  Goal createEmptyInstance() => Goal._();
  @$core.pragma('dart2js:noInline')
  static Goal getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Goal>(Goal.$_createMessage);
  static Goal? _defaultInstance;

  /// 1 steps?
  /// 2 calories?
  /// 3 moving time
  /// 4 standing time
  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
}

class WorkoutLocation extends $pb.GeneratedMessage {
  factory WorkoutLocation({
    $core.int? unknown1,
    $core.int? timestamp,
    $core.double? longitude,
    $core.double? latitude,
    $core.double? altitude,
    $core.double? speed,
    $core.double? bearing,
    $core.double? horizontalAccuracy,
    $core.double? verticalAccuracy,
  }) {
    final result = WorkoutLocation._();
    if (unknown1 != null) result.unknown1 = unknown1;
    if (timestamp != null) result.timestamp = timestamp;
    if (longitude != null) result.longitude = longitude;
    if (latitude != null) result.latitude = latitude;
    if (altitude != null) result.altitude = altitude;
    if (speed != null) result.speed = speed;
    if (bearing != null) result.bearing = bearing;
    if (horizontalAccuracy != null) result.horizontalAccuracy = horizontalAccuracy;
    if (verticalAccuracy != null) result.verticalAccuracy = verticalAccuracy;
    return result;
  }

  WorkoutLocation._();

  factory WorkoutLocation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutLocation()..mergeFromBuffer(data, registry);
  factory WorkoutLocation.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutLocation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutLocation',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutLocation.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'timestamp', fieldType: $pb.PbFieldType.OU3)
    ..aD(3, _omitFieldNames ? '' : 'longitude')
    ..aD(4, _omitFieldNames ? '' : 'latitude')
    ..aD(5, _omitFieldNames ? '' : 'altitude')
    ..aD(6, _omitFieldNames ? '' : 'speed', fieldType: $pb.PbFieldType.OF)
    ..aD(7, _omitFieldNames ? '' : 'bearing', fieldType: $pb.PbFieldType.OF)
    ..aD(8, _omitFieldNames ? '' : 'horizontalAccuracy', protoName: 'horizontalAccuracy', fieldType: $pb.PbFieldType.OF)
    ..aD(9, _omitFieldNames ? '' : 'verticalAccuracy', protoName: 'verticalAccuracy', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutLocation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutLocation copyWith(void Function(WorkoutLocation) updates) =>
      super.copyWith((message) => updates(message as WorkoutLocation)) as WorkoutLocation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutLocation() / WorkoutLocation.new instead')
  static WorkoutLocation create() => WorkoutLocation._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutLocation._();
  @$core.override
  WorkoutLocation createEmptyInstance() => WorkoutLocation._();
  @$core.pragma('dart2js:noInline')
  static WorkoutLocation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutLocation>(WorkoutLocation.$_createMessage);
  static WorkoutLocation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get timestamp => $_getIZ(1);
  @$pb.TagNumber(2)
  set timestamp($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestamp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get longitude => $_getN(2);
  @$pb.TagNumber(3)
  set longitude($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLongitude() => $_has(2);
  @$pb.TagNumber(3)
  void clearLongitude() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get latitude => $_getN(3);
  @$pb.TagNumber(4)
  set latitude($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLatitude() => $_has(3);
  @$pb.TagNumber(4)
  void clearLatitude() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get altitude => $_getN(4);
  @$pb.TagNumber(5)
  set altitude($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAltitude() => $_has(4);
  @$pb.TagNumber(5)
  void clearAltitude() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get speed => $_getN(5);
  @$pb.TagNumber(6)
  set speed($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSpeed() => $_has(5);
  @$pb.TagNumber(6)
  void clearSpeed() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get bearing => $_getN(6);
  @$pb.TagNumber(7)
  set bearing($core.double value) => $_setFloat(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBearing() => $_has(6);
  @$pb.TagNumber(7)
  void clearBearing() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get horizontalAccuracy => $_getN(7);
  @$pb.TagNumber(8)
  set horizontalAccuracy($core.double value) => $_setFloat(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHorizontalAccuracy() => $_has(7);
  @$pb.TagNumber(8)
  void clearHorizontalAccuracy() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get verticalAccuracy => $_getN(8);
  @$pb.TagNumber(9)
  set verticalAccuracy($core.double value) => $_setFloat(8, value);
  @$pb.TagNumber(9)
  $core.bool hasVerticalAccuracy() => $_has(8);
  @$pb.TagNumber(9)
  void clearVerticalAccuracy() => $_clearField(9);
}

class WorkoutStatusWatchV2 extends $pb.GeneratedMessage {
  factory WorkoutStatusWatchV2({
    $core.int? status,
    $core.int? timestamp,
    WorkoutStatusWatchV2Sport? sport,
    $core.int? unknown7,
  }) {
    final result = WorkoutStatusWatchV2._();
    if (status != null) result.status = status;
    if (timestamp != null) result.timestamp = timestamp;
    if (sport != null) result.sport = sport;
    if (unknown7 != null) result.unknown7 = unknown7;
    return result;
  }

  WorkoutStatusWatchV2._();

  factory WorkoutStatusWatchV2.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchV2()..mergeFromBuffer(data, registry);
  factory WorkoutStatusWatchV2.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchV2()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatusWatchV2',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatusWatchV2.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'timestamp', fieldType: $pb.PbFieldType.OU3)
    ..aOM<WorkoutStatusWatchV2Sport>(3, _omitFieldNames ? '' : 'sport',
        subBuilder: WorkoutStatusWatchV2Sport.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'unknown7', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchV2 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchV2 copyWith(void Function(WorkoutStatusWatchV2) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatusWatchV2)) as WorkoutStatusWatchV2;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatusWatchV2() / WorkoutStatusWatchV2.new instead')
  static WorkoutStatusWatchV2 create() => WorkoutStatusWatchV2._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatusWatchV2._();
  @$core.override
  WorkoutStatusWatchV2 createEmptyInstance() => WorkoutStatusWatchV2._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatusWatchV2 getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkoutStatusWatchV2>(WorkoutStatusWatchV2.$_createMessage);
  static WorkoutStatusWatchV2? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get status => $_getIZ(0);
  @$pb.TagNumber(1)
  set status($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get timestamp => $_getIZ(1);
  @$pb.TagNumber(2)
  set timestamp($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestamp() => $_clearField(2);

  @$pb.TagNumber(3)
  WorkoutStatusWatchV2Sport get sport => $_getN(2);
  @$pb.TagNumber(3)
  set sport(WorkoutStatusWatchV2Sport value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSport() => $_has(2);
  @$pb.TagNumber(3)
  void clearSport() => $_clearField(3);
  @$pb.TagNumber(3)
  WorkoutStatusWatchV2Sport ensureSport() => $_ensure(2);

  @$pb.TagNumber(7)
  $core.int get unknown7 => $_getIZ(3);
  @$pb.TagNumber(7)
  set unknown7($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(7)
  $core.bool hasUnknown7() => $_has(3);
  @$pb.TagNumber(7)
  void clearUnknown7() => $_clearField(7);
}

class WorkoutStatusWatchV2Sport extends $pb.GeneratedMessage {
  factory WorkoutStatusWatchV2Sport({
    $core.int? type,
  }) {
    final result = WorkoutStatusWatchV2Sport._();
    if (type != null) result.type = type;
    return result;
  }

  WorkoutStatusWatchV2Sport._();

  factory WorkoutStatusWatchV2Sport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchV2Sport()..mergeFromBuffer(data, registry);
  factory WorkoutStatusWatchV2Sport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatusWatchV2Sport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatusWatchV2Sport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatusWatchV2Sport.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchV2Sport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatusWatchV2Sport copyWith(void Function(WorkoutStatusWatchV2Sport) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatusWatchV2Sport)) as WorkoutStatusWatchV2Sport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatusWatchV2Sport() / WorkoutStatusWatchV2Sport.new instead')
  static WorkoutStatusWatchV2Sport create() => WorkoutStatusWatchV2Sport._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatusWatchV2Sport._();
  @$core.override
  WorkoutStatusWatchV2Sport createEmptyInstance() => WorkoutStatusWatchV2Sport._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatusWatchV2Sport getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WorkoutStatusWatchV2Sport>(WorkoutStatusWatchV2Sport.$_createMessage);
  static WorkoutStatusWatchV2Sport? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get type => $_getIZ(0);
  @$pb.TagNumber(1)
  set type($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);
}

class RealTimeStats extends $pb.GeneratedMessage {
  factory RealTimeStats({
    $core.int? steps,
    $core.int? calories,
    $core.int? unknown3,
    $core.int? heartRate,
    $core.int? unknown5,
    $core.int? standingHours,
  }) {
    final result = RealTimeStats._();
    if (steps != null) result.steps = steps;
    if (calories != null) result.calories = calories;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (heartRate != null) result.heartRate = heartRate;
    if (unknown5 != null) result.unknown5 = unknown5;
    if (standingHours != null) result.standingHours = standingHours;
    return result;
  }

  RealTimeStats._();

  factory RealTimeStats.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RealTimeStats()..mergeFromBuffer(data, registry);
  factory RealTimeStats.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RealTimeStats()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RealTimeStats',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RealTimeStats.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'calories', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'heartRate', protoName: 'heartRate', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'unknown5', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'standingHours', protoName: 'standingHours', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RealTimeStats clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RealTimeStats copyWith(void Function(RealTimeStats) updates) =>
      super.copyWith((message) => updates(message as RealTimeStats)) as RealTimeStats;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RealTimeStats() / RealTimeStats.new instead')
  static RealTimeStats create() => RealTimeStats._();
  static $pb.GeneratedMessage $_createMessage() => RealTimeStats._();
  @$core.override
  RealTimeStats createEmptyInstance() => RealTimeStats._();
  @$core.pragma('dart2js:noInline')
  static RealTimeStats getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RealTimeStats>(RealTimeStats.$_createMessage);
  static RealTimeStats? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get steps => $_getIZ(0);
  @$pb.TagNumber(1)
  set steps($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSteps() => $_has(0);
  @$pb.TagNumber(1)
  void clearSteps() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get calories => $_getIZ(1);
  @$pb.TagNumber(2)
  set calories($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCalories() => $_has(1);
  @$pb.TagNumber(2)
  void clearCalories() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get heartRate => $_getIZ(3);
  @$pb.TagNumber(4)
  set heartRate($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHeartRate() => $_has(3);
  @$pb.TagNumber(4)
  void clearHeartRate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get unknown5 => $_getIZ(4);
  @$pb.TagNumber(5)
  set unknown5($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnknown5() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnknown5() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get standingHours => $_getIZ(5);
  @$pb.TagNumber(6)
  set standingHours($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStandingHours() => $_has(5);
  @$pb.TagNumber(6)
  void clearStandingHours() => $_clearField(6);
}

/// SaA raw-sensor batch sent by band during a synthetic workout (subtype 53
/// = AstroBox FitnessID.WEAR_SENSOR_DATA). Each batch carries 10 accel + 10 gyro samples.
/// Mirrors AstroBox AxisSensor (wear_fitness.proto:757); we use optional vs required only.
class AxisSensor extends $pb.GeneratedMessage {
  factory AxisSensor({
    $fixnum.Int64? timestamp,
    $core.double? x,
    $core.double? y,
    $core.double? z,
  }) {
    final result = AxisSensor._();
    if (timestamp != null) result.timestamp = timestamp;
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (z != null) result.z = z;
    return result;
  }

  AxisSensor._();

  factory AxisSensor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AxisSensor()..mergeFromBuffer(data, registry);
  factory AxisSensor.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AxisSensor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AxisSensor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: AxisSensor.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'timestamp', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..aD(2, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'z', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AxisSensor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AxisSensor copyWith(void Function(AxisSensor) updates) =>
      super.copyWith((message) => updates(message as AxisSensor)) as AxisSensor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AxisSensor() / AxisSensor.new instead')
  static AxisSensor create() => AxisSensor._();
  static $pb.GeneratedMessage $_createMessage() => AxisSensor._();
  @$core.override
  AxisSensor createEmptyInstance() => AxisSensor._();
  @$core.pragma('dart2js:noInline')
  static AxisSensor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AxisSensor>(AxisSensor.$_createMessage);
  static AxisSensor? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get x => $_getN(1);
  @$pb.TagNumber(2)
  set x($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasX() => $_has(1);
  @$pb.TagNumber(2)
  void clearX() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get y => $_getN(2);
  @$pb.TagNumber(3)
  set y($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasY() => $_has(2);
  @$pb.TagNumber(3)
  void clearY() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get z => $_getN(3);
  @$pb.TagNumber(4)
  set z($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasZ() => $_has(3);
  @$pb.TagNumber(4)
  void clearZ() => $_clearField(4);
}

/// Field tags 5/6 are what Mi Band 10 emits on the wire — they do NOT match
/// AstroBox WearSensorData (accel/gyro = 1/2 there), so this stays a separate message.
class RawSensorBatch extends $pb.GeneratedMessage {
  factory RawSensorBatch({
    $core.Iterable<AxisSensor>? accel,
    $core.Iterable<AxisSensor>? gyro,
  }) {
    final result = RawSensorBatch._();
    if (accel != null) result.accel.addAll(accel);
    if (gyro != null) result.gyro.addAll(gyro);
    return result;
  }

  RawSensorBatch._();

  factory RawSensorBatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RawSensorBatch()..mergeFromBuffer(data, registry);
  factory RawSensorBatch.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RawSensorBatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RawSensorBatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RawSensorBatch.$_createMessage)
    ..pPM<AxisSensor>(5, _omitFieldNames ? '' : 'accel', subBuilder: AxisSensor.$_createMessage)
    ..pPM<AxisSensor>(6, _omitFieldNames ? '' : 'gyro', subBuilder: AxisSensor.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RawSensorBatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RawSensorBatch copyWith(void Function(RawSensorBatch) updates) =>
      super.copyWith((message) => updates(message as RawSensorBatch)) as RawSensorBatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RawSensorBatch() / RawSensorBatch.new instead')
  static RawSensorBatch create() => RawSensorBatch._();
  static $pb.GeneratedMessage $_createMessage() => RawSensorBatch._();
  @$core.override
  RawSensorBatch createEmptyInstance() => RawSensorBatch._();
  @$core.pragma('dart2js:noInline')
  static RawSensorBatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RawSensorBatch>(RawSensorBatch.$_createMessage);
  static RawSensorBatch? _defaultInstance;

  @$pb.TagNumber(5)
  $pb.PbList<AxisSensor> get accel => $_getList(0);

  @$pb.TagNumber(6)
  $pb.PbList<AxisSensor> get gyro => $_getList(1);
}

/// Live workout stats pushed by the phone during a phone-driven workout (subtype 49 = AstroBox
/// FitnessID.PHONE_SPORT_DATA_V2A). The band renders these values on its workout screen; it never
/// computes them itself while the phone owns the session, and blanks the screen if the stream
/// stops altogether.
/// Tags beyond 4 exist on the wire but are not needed here.
class WorkoutStatsPhone extends $pb.GeneratedMessage {
  factory WorkoutStatsPhone({
    $core.int? durationSeconds,
    $core.int? heartRate,
    $core.int? calories,
    $core.int? distance,
  }) {
    final result = WorkoutStatsPhone._();
    if (durationSeconds != null) result.durationSeconds = durationSeconds;
    if (heartRate != null) result.heartRate = heartRate;
    if (calories != null) result.calories = calories;
    if (distance != null) result.distance = distance;
    return result;
  }

  WorkoutStatsPhone._();

  factory WorkoutStatsPhone.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatsPhone()..mergeFromBuffer(data, registry);
  factory WorkoutStatsPhone.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatsPhone()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatsPhone',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatsPhone.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'durationSeconds', protoName: 'durationSeconds', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'heartRate', protoName: 'heartRate', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'calories', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'distance', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatsPhone clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatsPhone copyWith(void Function(WorkoutStatsPhone) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatsPhone)) as WorkoutStatsPhone;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatsPhone() / WorkoutStatsPhone.new instead')
  static WorkoutStatsPhone create() => WorkoutStatsPhone._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatsPhone._();
  @$core.override
  WorkoutStatsPhone createEmptyInstance() => WorkoutStatsPhone._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatsPhone getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutStatsPhone>(WorkoutStatsPhone.$_createMessage);
  static WorkoutStatsPhone? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get durationSeconds => $_getIZ(0);
  @$pb.TagNumber(1)
  set durationSeconds($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDurationSeconds() => $_has(0);
  @$pb.TagNumber(1)
  void clearDurationSeconds() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get heartRate => $_getIZ(1);
  @$pb.TagNumber(2)
  set heartRate($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHeartRate() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeartRate() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get calories => $_getIZ(2);
  @$pb.TagNumber(3)
  set calories($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCalories() => $_has(2);
  @$pb.TagNumber(3)
  void clearCalories() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get distance => $_getIZ(3);
  @$pb.TagNumber(4)
  set distance($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDistance() => $_has(3);
  @$pb.TagNumber(4)
  void clearDistance() => $_clearField(4);
}

/// The watch's own copy of the stats, pushed once a second for as long as a workout is open,
/// whatever rate the phone sends at. Tags beyond 4 exist on the wire but are not consumed here.
class WorkoutStatsWatch extends $pb.GeneratedMessage {
  factory WorkoutStatsWatch({
    $core.int? heartRate,
    $core.int? calories,
    $core.int? steps,
    $core.int? distance,
  }) {
    final result = WorkoutStatsWatch._();
    if (heartRate != null) result.heartRate = heartRate;
    if (calories != null) result.calories = calories;
    if (steps != null) result.steps = steps;
    if (distance != null) result.distance = distance;
    return result;
  }

  WorkoutStatsWatch._();

  factory WorkoutStatsWatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatsWatch()..mergeFromBuffer(data, registry);
  factory WorkoutStatsWatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutStatsWatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutStatsWatch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutStatsWatch.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'heartRate', protoName: 'heartRate', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'calories', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'distance', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatsWatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutStatsWatch copyWith(void Function(WorkoutStatsWatch) updates) =>
      super.copyWith((message) => updates(message as WorkoutStatsWatch)) as WorkoutStatsWatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutStatsWatch() / WorkoutStatsWatch.new instead')
  static WorkoutStatsWatch create() => WorkoutStatsWatch._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutStatsWatch._();
  @$core.override
  WorkoutStatsWatch createEmptyInstance() => WorkoutStatsWatch._();
  @$core.pragma('dart2js:noInline')
  static WorkoutStatsWatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutStatsWatch>(WorkoutStatsWatch.$_createMessage);
  static WorkoutStatsWatch? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get heartRate => $_getIZ(0);
  @$pb.TagNumber(1)
  set heartRate($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHeartRate() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeartRate() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get calories => $_getIZ(1);
  @$pb.TagNumber(2)
  set calories($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCalories() => $_has(1);
  @$pb.TagNumber(2)
  void clearCalories() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get steps => $_getIZ(2);
  @$pb.TagNumber(3)
  set steps($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSteps() => $_has(2);
  @$pb.TagNumber(3)
  void clearSteps() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get distance => $_getIZ(3);
  @$pb.TagNumber(4)
  set distance($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDistance() => $_has(3);
  @$pb.TagNumber(4)
  void clearDistance() => $_clearField(4);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
