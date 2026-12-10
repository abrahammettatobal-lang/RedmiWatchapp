// This is a generated file - do not edit.
//
// Generated from xiaomi.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'xiaomi/wear_account.pb.dart' as $0;
import 'xiaomi/wear_calendar.pb.dart' as $6;
import 'xiaomi/wear_clock.pb.dart' as $7;
import 'xiaomi/wear_contact.pb.dart' as $10;
import 'xiaomi/wear_fitness.pb.dart' as $4;
import 'xiaomi/wear_mass.pb.dart' as $11;
import 'xiaomi/wear_media.pb.dart' as $8;
import 'xiaomi/wear_notification.pb.dart' as $3;
import 'xiaomi/wear_system.pb.dart' as $1;
import 'xiaomi/wear_thirdparty_app.pb.dart' as $9;
import 'xiaomi/wear_watch_face.pb.dart' as $2;
import 'xiaomi/wear_weather.pb.dart' as $5;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Command extends $pb.GeneratedMessage {
  factory Command({
    $core.int? type,
    $core.int? subtype,
    $0.Account? auth,
    $1.System? system,
    $2.Watchface? watchface,
    $3.Notification? notification,
    $4.Health? health,
    $5.Weather? weather,
    $6.Calendar? calendar,
    $7.Schedule? schedule,
    $8.Music? music,
    $9.Rpk? rpk,
    $10.Phonebook? phonebook,
    $11.DataUpload? dataUpload,
    $core.int? status,
  }) {
    final result = Command._();
    if (type != null) result.type = type;
    if (subtype != null) result.subtype = subtype;
    if (auth != null) result.auth = auth;
    if (system != null) result.system = system;
    if (watchface != null) result.watchface = watchface;
    if (notification != null) result.notification = notification;
    if (health != null) result.health = health;
    if (weather != null) result.weather = weather;
    if (calendar != null) result.calendar = calendar;
    if (schedule != null) result.schedule = schedule;
    if (music != null) result.music = music;
    if (rpk != null) result.rpk = rpk;
    if (phonebook != null) result.phonebook = phonebook;
    if (dataUpload != null) result.dataUpload = dataUpload;
    if (status != null) result.status = status;
    return result;
  }

  Command._();

  factory Command.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromBuffer(data, registry);
  factory Command.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Command',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Command.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.QU3)
    ..aI(2, _omitFieldNames ? '' : 'subtype', fieldType: $pb.PbFieldType.OU3)
    ..aOM<$0.Account>(3, _omitFieldNames ? '' : 'auth', subBuilder: $0.Account.$_createMessage)
    ..aOM<$1.System>(4, _omitFieldNames ? '' : 'system', subBuilder: $1.System.$_createMessage)
    ..aOM<$2.Watchface>(6, _omitFieldNames ? '' : 'watchface', subBuilder: $2.Watchface.$_createMessage)
    ..aOM<$3.Notification>(9, _omitFieldNames ? '' : 'notification', subBuilder: $3.Notification.$_createMessage)
    ..aOM<$4.Health>(10, _omitFieldNames ? '' : 'health', subBuilder: $4.Health.$_createMessage)
    ..aOM<$5.Weather>(12, _omitFieldNames ? '' : 'weather', subBuilder: $5.Weather.$_createMessage)
    ..aOM<$6.Calendar>(14, _omitFieldNames ? '' : 'calendar', subBuilder: $6.Calendar.$_createMessage)
    ..aOM<$7.Schedule>(19, _omitFieldNames ? '' : 'schedule', subBuilder: $7.Schedule.$_createMessage)
    ..aOM<$8.Music>(20, _omitFieldNames ? '' : 'music', subBuilder: $8.Music.$_createMessage)
    ..aOM<$9.Rpk>(22, _omitFieldNames ? '' : 'rpk', subBuilder: $9.Rpk.$_createMessage)
    ..aOM<$10.Phonebook>(23, _omitFieldNames ? '' : 'phonebook', subBuilder: $10.Phonebook.$_createMessage)
    ..aOM<$11.DataUpload>(24, _omitFieldNames ? '' : 'dataUpload',
        protoName: 'dataUpload', subBuilder: $11.DataUpload.$_createMessage)
    ..aI(100, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command copyWith(void Function(Command) updates) =>
      super.copyWith((message) => updates(message as Command)) as Command;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Command() / Command.new instead')
  static Command create() => Command._();
  static $pb.GeneratedMessage $_createMessage() => Command._();
  @$core.override
  Command createEmptyInstance() => Command._();
  @$core.pragma('dart2js:noInline')
  static Command getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Command>(Command.$_createMessage);
  static Command? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get type => $_getIZ(0);
  @$pb.TagNumber(1)
  set type($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get subtype => $_getIZ(1);
  @$pb.TagNumber(2)
  set subtype($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubtype() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubtype() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Account get auth => $_getN(2);
  @$pb.TagNumber(3)
  set auth($0.Account value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAuth() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuth() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Account ensureAuth() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.System get system => $_getN(3);
  @$pb.TagNumber(4)
  set system($1.System value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSystem() => $_has(3);
  @$pb.TagNumber(4)
  void clearSystem() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.System ensureSystem() => $_ensure(3);

  @$pb.TagNumber(6)
  $2.Watchface get watchface => $_getN(4);
  @$pb.TagNumber(6)
  set watchface($2.Watchface value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasWatchface() => $_has(4);
  @$pb.TagNumber(6)
  void clearWatchface() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Watchface ensureWatchface() => $_ensure(4);

  @$pb.TagNumber(9)
  $3.Notification get notification => $_getN(5);
  @$pb.TagNumber(9)
  set notification($3.Notification value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasNotification() => $_has(5);
  @$pb.TagNumber(9)
  void clearNotification() => $_clearField(9);
  @$pb.TagNumber(9)
  $3.Notification ensureNotification() => $_ensure(5);

  /// 8, 10 get
  @$pb.TagNumber(10)
  $4.Health get health => $_getN(6);
  @$pb.TagNumber(10)
  set health($4.Health value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasHealth() => $_has(6);
  @$pb.TagNumber(10)
  void clearHealth() => $_clearField(10);
  @$pb.TagNumber(10)
  $4.Health ensureHealth() => $_ensure(6);

  @$pb.TagNumber(12)
  $5.Weather get weather => $_getN(7);
  @$pb.TagNumber(12)
  set weather($5.Weather value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasWeather() => $_has(7);
  @$pb.TagNumber(12)
  void clearWeather() => $_clearField(12);
  @$pb.TagNumber(12)
  $5.Weather ensureWeather() => $_ensure(7);

  @$pb.TagNumber(14)
  $6.Calendar get calendar => $_getN(8);
  @$pb.TagNumber(14)
  set calendar($6.Calendar value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasCalendar() => $_has(8);
  @$pb.TagNumber(14)
  void clearCalendar() => $_clearField(14);
  @$pb.TagNumber(14)
  $6.Calendar ensureCalendar() => $_ensure(8);

  @$pb.TagNumber(19)
  $7.Schedule get schedule => $_getN(9);
  @$pb.TagNumber(19)
  set schedule($7.Schedule value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasSchedule() => $_has(9);
  @$pb.TagNumber(19)
  void clearSchedule() => $_clearField(19);
  @$pb.TagNumber(19)
  $7.Schedule ensureSchedule() => $_ensure(9);

  @$pb.TagNumber(20)
  $8.Music get music => $_getN(10);
  @$pb.TagNumber(20)
  set music($8.Music value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasMusic() => $_has(10);
  @$pb.TagNumber(20)
  void clearMusic() => $_clearField(20);
  @$pb.TagNumber(20)
  $8.Music ensureMusic() => $_ensure(10);

  @$pb.TagNumber(22)
  $9.Rpk get rpk => $_getN(11);
  @$pb.TagNumber(22)
  set rpk($9.Rpk value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasRpk() => $_has(11);
  @$pb.TagNumber(22)
  void clearRpk() => $_clearField(22);
  @$pb.TagNumber(22)
  $9.Rpk ensureRpk() => $_ensure(11);

  /// command type 21
  @$pb.TagNumber(23)
  $10.Phonebook get phonebook => $_getN(12);
  @$pb.TagNumber(23)
  set phonebook($10.Phonebook value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasPhonebook() => $_has(12);
  @$pb.TagNumber(23)
  void clearPhonebook() => $_clearField(23);
  @$pb.TagNumber(23)
  $10.Phonebook ensurePhonebook() => $_ensure(12);

  /// type 22
  @$pb.TagNumber(24)
  $11.DataUpload get dataUpload => $_getN(13);
  @$pb.TagNumber(24)
  set dataUpload($11.DataUpload value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasDataUpload() => $_has(13);
  @$pb.TagNumber(24)
  void clearDataUpload() => $_clearField(24);
  @$pb.TagNumber(24)
  $11.DataUpload ensureDataUpload() => $_ensure(13);

  @$pb.TagNumber(100)
  $core.int get status => $_getIZ(14);
  @$pb.TagNumber(100)
  set status($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(100)
  $core.bool hasStatus() => $_has(14);
  @$pb.TagNumber(100)
  void clearStatus() => $_clearField(100);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
