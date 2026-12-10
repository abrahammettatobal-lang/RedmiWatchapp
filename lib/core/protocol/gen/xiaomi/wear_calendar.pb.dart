// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_calendar.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Calendar extends $pb.GeneratedMessage {
  factory Calendar({
    CalendarInfo_List? calendarSync,
  }) {
    final result = Calendar._();
    if (calendarSync != null) result.calendarSync = calendarSync;
    return result;
  }

  Calendar._();

  factory Calendar.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Calendar()..mergeFromBuffer(data, registry);
  factory Calendar.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Calendar()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Calendar',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Calendar.$_createMessage)
    ..aOM<CalendarInfo_List>(2, _omitFieldNames ? '' : 'calendarSync',
        protoName: 'calendarSync', subBuilder: CalendarInfo_List.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Calendar clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Calendar copyWith(void Function(Calendar) updates) =>
      super.copyWith((message) => updates(message as Calendar)) as Calendar;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Calendar() / Calendar.new instead')
  static Calendar create() => Calendar._();
  static $pb.GeneratedMessage $_createMessage() => Calendar._();
  @$core.override
  Calendar createEmptyInstance() => Calendar._();
  @$core.pragma('dart2js:noInline')
  static Calendar getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Calendar>(Calendar.$_createMessage);
  static Calendar? _defaultInstance;

  @$pb.TagNumber(2)
  CalendarInfo_List get calendarSync => $_getN(0);
  @$pb.TagNumber(2)
  set calendarSync(CalendarInfo_List value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCalendarSync() => $_has(0);
  @$pb.TagNumber(2)
  void clearCalendarSync() => $_clearField(2);
  @$pb.TagNumber(2)
  CalendarInfo_List ensureCalendarSync() => $_ensure(0);
}

class CalendarInfo_List extends $pb.GeneratedMessage {
  factory CalendarInfo_List({
    $core.Iterable<CalendarInfo>? event,
    $core.bool? disabled,
  }) {
    final result = CalendarInfo_List._();
    if (event != null) result.event.addAll(event);
    if (disabled != null) result.disabled = disabled;
    return result;
  }

  CalendarInfo_List._();

  factory CalendarInfo_List.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalendarInfo_List()..mergeFromBuffer(data, registry);
  factory CalendarInfo_List.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalendarInfo_List()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CalendarInfo.List',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: CalendarInfo_List.$_createMessage)
    ..pPM<CalendarInfo>(1, _omitFieldNames ? '' : 'event', subBuilder: CalendarInfo.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'disabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalendarInfo_List clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalendarInfo_List copyWith(void Function(CalendarInfo_List) updates) =>
      super.copyWith((message) => updates(message as CalendarInfo_List)) as CalendarInfo_List;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CalendarInfo_List() / CalendarInfo_List.new instead')
  static CalendarInfo_List create() => CalendarInfo_List._();
  static $pb.GeneratedMessage $_createMessage() => CalendarInfo_List._();
  @$core.override
  CalendarInfo_List createEmptyInstance() => CalendarInfo_List._();
  @$core.pragma('dart2js:noInline')
  static CalendarInfo_List getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CalendarInfo_List>(CalendarInfo_List.$_createMessage);
  static CalendarInfo_List? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CalendarInfo> get event => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get disabled => $_getBF(1);
  @$pb.TagNumber(2)
  set disabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisabled() => $_clearField(2);
}

class CalendarInfo extends $pb.GeneratedMessage {
  factory CalendarInfo({
    $core.String? title,
    $core.String? description,
    $core.String? location,
    $core.int? start,
    $core.int? end,
    $core.bool? allDay,
    $core.int? notifyMinutesBefore,
  }) {
    final result = CalendarInfo._();
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (location != null) result.location = location;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    if (allDay != null) result.allDay = allDay;
    if (notifyMinutesBefore != null) result.notifyMinutesBefore = notifyMinutesBefore;
    return result;
  }

  CalendarInfo._();

  factory CalendarInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalendarInfo()..mergeFromBuffer(data, registry);
  factory CalendarInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalendarInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CalendarInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: CalendarInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'location')
    ..aI(4, _omitFieldNames ? '' : 'start', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'end', fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'allDay', protoName: 'allDay')
    ..aI(7, _omitFieldNames ? '' : 'notifyMinutesBefore',
        protoName: 'notifyMinutesBefore', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalendarInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalendarInfo copyWith(void Function(CalendarInfo) updates) =>
      super.copyWith((message) => updates(message as CalendarInfo)) as CalendarInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CalendarInfo() / CalendarInfo.new instead')
  static CalendarInfo create() => CalendarInfo._();
  static $pb.GeneratedMessage $_createMessage() => CalendarInfo._();
  @$core.override
  CalendarInfo createEmptyInstance() => CalendarInfo._();
  @$core.pragma('dart2js:noInline')
  static CalendarInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CalendarInfo>(CalendarInfo.$_createMessage);
  static CalendarInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get location => $_getSZ(2);
  @$pb.TagNumber(3)
  set location($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocation() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocation() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get start => $_getIZ(3);
  @$pb.TagNumber(4)
  set start($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStart() => $_has(3);
  @$pb.TagNumber(4)
  void clearStart() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get end => $_getIZ(4);
  @$pb.TagNumber(5)
  set end($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnd() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnd() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get allDay => $_getBF(5);
  @$pb.TagNumber(6)
  set allDay($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAllDay() => $_has(5);
  @$pb.TagNumber(6)
  void clearAllDay() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get notifyMinutesBefore => $_getIZ(6);
  @$pb.TagNumber(7)
  set notifyMinutesBefore($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNotifyMinutesBefore() => $_has(6);
  @$pb.TagNumber(7)
  void clearNotifyMinutesBefore() => $_clearField(7);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
