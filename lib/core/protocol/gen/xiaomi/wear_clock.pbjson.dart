// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_clock.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use scheduleDescriptor instead')
const Schedule$json = {
  '1': 'Schedule',
  '2': [
    {'1': 'alarms', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.Alarms', '10': 'alarms'},
    {'1': 'createAlarm', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.AlarmDetails', '10': 'createAlarm'},
    {'1': 'editAlarm', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.AlarmInfo', '10': 'editAlarm'},
    {'1': 'ackId', '3': 4, '4': 1, '5': 13, '10': 'ackId'},
    {'1': 'deleteAlarm', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.AlarmDelete', '10': 'deleteAlarm'},
    {'1': 'sleepMode', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.SleepMode', '10': 'sleepMode'},
    {'1': 'reminders', '3': 10, '4': 1, '5': 11, '6': '.xiaomi.Reminders', '10': 'reminders'},
    {'1': 'worldClocks', '3': 11, '4': 1, '5': 11, '6': '.xiaomi.WorldClocks', '10': 'worldClocks'},
    {'1': 'worldClockStatus', '3': 13, '4': 1, '5': 13, '10': 'worldClockStatus'},
    {'1': 'createReminder', '3': 14, '4': 1, '5': 11, '6': '.xiaomi.ReminderDetails', '10': 'createReminder'},
    {'1': 'editReminder', '3': 15, '4': 1, '5': 11, '6': '.xiaomi.ReminderInfo', '10': 'editReminder'},
    {'1': 'deleteReminder', '3': 17, '4': 1, '5': 11, '6': '.xiaomi.ReminderDelete', '10': 'deleteReminder'},
  ],
};

/// Descriptor for `Schedule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scheduleDescriptor =
    $convert.base64Decode('CghTY2hlZHVsZRImCgZhbGFybXMYASABKAsyDi54aWFvbWkuQWxhcm1zUgZhbGFybXMSNgoLY3'
        'JlYXRlQWxhcm0YAiABKAsyFC54aWFvbWkuQWxhcm1EZXRhaWxzUgtjcmVhdGVBbGFybRIvCgll'
        'ZGl0QWxhcm0YAyABKAsyES54aWFvbWkuQWxhcm1JbmZvUgllZGl0QWxhcm0SFAoFYWNrSWQYBC'
        'ABKA1SBWFja0lkEjUKC2RlbGV0ZUFsYXJtGAUgASgLMhMueGlhb21pLkFsYXJtRGVsZXRlUgtk'
        'ZWxldGVBbGFybRIvCglzbGVlcE1vZGUYCSABKAsyES54aWFvbWkuU2xlZXBNb2RlUglzbGVlcE'
        '1vZGUSLwoJcmVtaW5kZXJzGAogASgLMhEueGlhb21pLlJlbWluZGVyc1IJcmVtaW5kZXJzEjUK'
        'C3dvcmxkQ2xvY2tzGAsgASgLMhMueGlhb21pLldvcmxkQ2xvY2tzUgt3b3JsZENsb2NrcxIqCh'
        'B3b3JsZENsb2NrU3RhdHVzGA0gASgNUhB3b3JsZENsb2NrU3RhdHVzEj8KDmNyZWF0ZVJlbWlu'
        'ZGVyGA4gASgLMhcueGlhb21pLlJlbWluZGVyRGV0YWlsc1IOY3JlYXRlUmVtaW5kZXISOAoMZW'
        'RpdFJlbWluZGVyGA8gASgLMhQueGlhb21pLlJlbWluZGVySW5mb1IMZWRpdFJlbWluZGVyEj4K'
        'DmRlbGV0ZVJlbWluZGVyGBEgASgLMhYueGlhb21pLlJlbWluZGVyRGVsZXRlUg5kZWxldGVSZW'
        '1pbmRlcg==');

@$core.Deprecated('Use alarmsDescriptor instead')
const Alarms$json = {
  '1': 'Alarms',
  '2': [
    {'1': 'maxAlarms', '3': 2, '4': 1, '5': 13, '10': 'maxAlarms'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
    {'1': 'unknown4', '3': 4, '4': 1, '5': 13, '10': 'unknown4'},
    {'1': 'alarm', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.AlarmInfo', '10': 'alarm'},
  ],
};

/// Descriptor for `Alarms`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alarmsDescriptor =
    $convert.base64Decode('CgZBbGFybXMSHAoJbWF4QWxhcm1zGAIgASgNUgltYXhBbGFybXMSGgoIdW5rbm93bjMYAyABKA'
        '1SCHVua25vd24zEhoKCHVua25vd240GAQgASgNUgh1bmtub3duNBInCgVhbGFybRgBIAMoCzIR'
        'LnhpYW9taS5BbGFybUluZm9SBWFsYXJt');

@$core.Deprecated('Use alarmInfoDescriptor instead')
const AlarmInfo$json = {
  '1': 'AlarmInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'alarmDetails', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.AlarmDetails', '10': 'alarmDetails'},
  ],
};

/// Descriptor for `AlarmInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alarmInfoDescriptor =
    $convert.base64Decode('CglBbGFybUluZm8SDgoCaWQYASABKA1SAmlkEjgKDGFsYXJtRGV0YWlscxgCIAEoCzIULnhpYW'
        '9taS5BbGFybURldGFpbHNSDGFsYXJtRGV0YWlscw==');

@$core.Deprecated('Use alarmDetailsDescriptor instead')
const AlarmDetails$json = {
  '1': 'AlarmDetails',
  '2': [
    {'1': 'time', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'time'},
    {'1': 'repeatMode', '3': 3, '4': 1, '5': 13, '10': 'repeatMode'},
    {'1': 'repeatFlags', '3': 4, '4': 1, '5': 13, '10': 'repeatFlags'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'smart', '3': 7, '4': 1, '5': 13, '10': 'smart'},
  ],
};

/// Descriptor for `AlarmDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alarmDetailsDescriptor =
    $convert.base64Decode('CgxBbGFybURldGFpbHMSJgoEdGltZRgCIAEoCzISLnhpYW9taS5Ib3VyTWludXRlUgR0aW1lEh'
        '4KCnJlcGVhdE1vZGUYAyABKA1SCnJlcGVhdE1vZGUSIAoLcmVwZWF0RmxhZ3MYBCABKA1SC3Jl'
        'cGVhdEZsYWdzEhgKB2VuYWJsZWQYBSABKAhSB2VuYWJsZWQSFAoFc21hcnQYByABKA1SBXNtYX'
        'J0');

@$core.Deprecated('Use alarmDeleteDescriptor instead')
const AlarmDelete$json = {
  '1': 'AlarmDelete',
  '2': [
    {'1': 'id', '3': 1, '4': 3, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `AlarmDelete`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alarmDeleteDescriptor = $convert.base64Decode('CgtBbGFybURlbGV0ZRIOCgJpZBgBIAMoDVICaWQ=');

@$core.Deprecated('Use sleepModeDescriptor instead')
const SleepMode$json = {
  '1': 'SleepMode',
  '2': [
    {'1': 'enabled', '3': 1, '4': 2, '5': 8, '10': 'enabled'},
    {'1': 'schedule', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.SleepModeSchedule', '10': 'schedule'},
  ],
};

/// Descriptor for `SleepMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sleepModeDescriptor =
    $convert.base64Decode('CglTbGVlcE1vZGUSGAoHZW5hYmxlZBgBIAIoCFIHZW5hYmxlZBI1CghzY2hlZHVsZRgCIAEoCz'
        'IZLnhpYW9taS5TbGVlcE1vZGVTY2hlZHVsZVIIc2NoZWR1bGU=');

@$core.Deprecated('Use sleepModeScheduleDescriptor instead')
const SleepModeSchedule$json = {
  '1': 'SleepModeSchedule',
  '2': [
    {'1': 'start', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'start'},
    {'1': 'end', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'end'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
  ],
};

/// Descriptor for `SleepModeSchedule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sleepModeScheduleDescriptor =
    $convert.base64Decode('ChFTbGVlcE1vZGVTY2hlZHVsZRIoCgVzdGFydBgBIAEoCzISLnhpYW9taS5Ib3VyTWludXRlUg'
        'VzdGFydBIkCgNlbmQYAiABKAsyEi54aWFvbWkuSG91ck1pbnV0ZVIDZW5kEhoKCHVua25vd24z'
        'GAMgASgNUgh1bmtub3duMw==');

@$core.Deprecated('Use remindersDescriptor instead')
const Reminders$json = {
  '1': 'Reminders',
  '2': [
    {'1': 'reminder', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.ReminderInfo', '10': 'reminder'},
    {'1': 'maxReminders', '3': 2, '4': 1, '5': 13, '10': 'maxReminders'},
  ],
};

/// Descriptor for `Reminders`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List remindersDescriptor =
    $convert.base64Decode('CglSZW1pbmRlcnMSMAoIcmVtaW5kZXIYASADKAsyFC54aWFvbWkuUmVtaW5kZXJJbmZvUghyZW'
        '1pbmRlchIiCgxtYXhSZW1pbmRlcnMYAiABKA1SDG1heFJlbWluZGVycw==');

@$core.Deprecated('Use reminderInfoDescriptor instead')
const ReminderInfo$json = {
  '1': 'ReminderInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'reminderDetails', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.ReminderDetails', '10': 'reminderDetails'},
  ],
};

/// Descriptor for `ReminderInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reminderInfoDescriptor =
    $convert.base64Decode('CgxSZW1pbmRlckluZm8SDgoCaWQYASABKA1SAmlkEkEKD3JlbWluZGVyRGV0YWlscxgCIAEoCz'
        'IXLnhpYW9taS5SZW1pbmRlckRldGFpbHNSD3JlbWluZGVyRGV0YWlscw==');

@$core.Deprecated('Use reminderDetailsDescriptor instead')
const ReminderDetails$json = {
  '1': 'ReminderDetails',
  '2': [
    {'1': 'date', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.Date', '10': 'date'},
    {'1': 'time', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.Time', '10': 'time'},
    {'1': 'repeatMode', '3': 3, '4': 1, '5': 13, '10': 'repeatMode'},
    {'1': 'repeatFlags', '3': 4, '4': 1, '5': 13, '10': 'repeatFlags'},
    {'1': 'title', '3': 5, '4': 1, '5': 9, '10': 'title'},
  ],
};

/// Descriptor for `ReminderDetails`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reminderDetailsDescriptor =
    $convert.base64Decode('Cg9SZW1pbmRlckRldGFpbHMSIAoEZGF0ZRgBIAEoCzIMLnhpYW9taS5EYXRlUgRkYXRlEiAKBH'
        'RpbWUYAiABKAsyDC54aWFvbWkuVGltZVIEdGltZRIeCgpyZXBlYXRNb2RlGAMgASgNUgpyZXBl'
        'YXRNb2RlEiAKC3JlcGVhdEZsYWdzGAQgASgNUgtyZXBlYXRGbGFncxIUCgV0aXRsZRgFIAEoCV'
        'IFdGl0bGU=');

@$core.Deprecated('Use reminderDeleteDescriptor instead')
const ReminderDelete$json = {
  '1': 'ReminderDelete',
  '2': [
    {'1': 'id', '3': 1, '4': 3, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `ReminderDelete`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reminderDeleteDescriptor =
    $convert.base64Decode('Cg5SZW1pbmRlckRlbGV0ZRIOCgJpZBgBIAMoDVICaWQ=');

@$core.Deprecated('Use worldClocksDescriptor instead')
const WorldClocks$json = {
  '1': 'WorldClocks',
  '2': [
    {'1': 'worldClock', '3': 1, '4': 3, '5': 9, '10': 'worldClock'},
  ],
};

/// Descriptor for `WorldClocks`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List worldClocksDescriptor =
    $convert.base64Decode('CgtXb3JsZENsb2NrcxIeCgp3b3JsZENsb2NrGAEgAygJUgp3b3JsZENsb2Nr');
