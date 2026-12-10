// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_fitness.proto.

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

@$core.Deprecated('Use spo2ModeDescriptor instead')
const Spo2Mode$json = {
  '1': 'Spo2Mode',
  '2': [
    {'1': 'SPO2_MODE_OFF', '2': 0},
    {'1': 'SPO2_MODE_SLEEP_ONLY', '2': 1},
    {'1': 'SPO2_MODE_ALL_DAY', '2': 2},
  ],
};

/// Descriptor for `Spo2Mode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List spo2ModeDescriptor =
    $convert.base64Decode('CghTcG8yTW9kZRIRCg1TUE8yX01PREVfT0ZGEAASGAoUU1BPMl9NT0RFX1NMRUVQX09OTFkQAR'
        'IVChFTUE8yX01PREVfQUxMX0RBWRAC');

@$core.Deprecated('Use healthDescriptor instead')
const Health$json = {
  '1': 'Health',
  '2': [
    {'1': 'userInfo', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.UserInfo', '10': 'userInfo'},
    {'1': 'activityRequestFileIds', '3': 2, '4': 1, '5': 12, '10': 'activityRequestFileIds'},
    {'1': 'activitySyncAckFileIds', '3': 3, '4': 1, '5': 12, '10': 'activitySyncAckFileIds'},
    {
      '1': 'activitySyncRequestToday',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.ActivitySyncRequestToday',
      '10': 'activitySyncRequestToday'
    },
    {'1': 'spo2', '3': 7, '4': 1, '5': 11, '6': '.xiaomi.SpO2', '10': 'spo2'},
    {'1': 'heartRate', '3': 8, '4': 1, '5': 11, '6': '.xiaomi.HeartRate', '10': 'heartRate'},
    {'1': 'standingReminder', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.StandingReminder', '10': 'standingReminder'},
    {'1': 'stress', '3': 10, '4': 1, '5': 11, '6': '.xiaomi.Stress', '10': 'stress'},
    {'1': 'goalNotification', '3': 13, '4': 1, '5': 11, '6': '.xiaomi.GoalNotification', '10': 'goalNotification'},
    {'1': 'vitalityScore', '3': 14, '4': 1, '5': 11, '6': '.xiaomi.VitalityScore', '10': 'vitalityScore'},
    {
      '1': 'workoutStatusWatch',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.WorkoutStatusWatch',
      '10': 'workoutStatusWatch'
    },
    {
      '1': 'workoutStatusWatchV2',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.WorkoutStatusWatchV2',
      '10': 'workoutStatusWatchV2'
    },
    {'1': 'workoutOpenWatch', '3': 25, '4': 1, '5': 11, '6': '.xiaomi.WorkoutOpenWatch', '10': 'workoutOpenWatch'},
    {'1': 'workoutOpenReply', '3': 26, '4': 1, '5': 11, '6': '.xiaomi.WorkoutOpenReply', '10': 'workoutOpenReply'},
    {'1': 'goalsConfig', '3': 38, '4': 1, '5': 11, '6': '.xiaomi.GoalsConfig', '10': 'goalsConfig'},
    {'1': 'workoutLocation', '3': 40, '4': 1, '5': 11, '6': '.xiaomi.WorkoutLocation', '10': 'workoutLocation'},
    {'1': 'realTimeStats', '3': 39, '4': 1, '5': 11, '6': '.xiaomi.RealTimeStats', '10': 'realTimeStats'},
    {'1': 'rawSensorBatch', '3': 15, '4': 1, '5': 11, '6': '.xiaomi.RawSensorBatch', '10': 'rawSensorBatch'},
    {'1': 'workoutStatsPhone', '3': 41, '4': 1, '5': 11, '6': '.xiaomi.WorkoutStatsPhone', '10': 'workoutStatsPhone'},
    {'1': 'workoutStatsWatch', '3': 42, '4': 1, '5': 11, '6': '.xiaomi.WorkoutStatsWatch', '10': 'workoutStatsWatch'},
  ],
};

/// Descriptor for `Health`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List healthDescriptor =
    $convert.base64Decode('CgZIZWFsdGgSLAoIdXNlckluZm8YASABKAsyEC54aWFvbWkuVXNlckluZm9SCHVzZXJJbmZvEj'
        'YKFmFjdGl2aXR5UmVxdWVzdEZpbGVJZHMYAiABKAxSFmFjdGl2aXR5UmVxdWVzdEZpbGVJZHMS'
        'NgoWYWN0aXZpdHlTeW5jQWNrRmlsZUlkcxgDIAEoDFIWYWN0aXZpdHlTeW5jQWNrRmlsZUlkcx'
        'JcChhhY3Rpdml0eVN5bmNSZXF1ZXN0VG9kYXkYBSABKAsyIC54aWFvbWkuQWN0aXZpdHlTeW5j'
        'UmVxdWVzdFRvZGF5UhhhY3Rpdml0eVN5bmNSZXF1ZXN0VG9kYXkSIAoEc3BvMhgHIAEoCzIMLn'
        'hpYW9taS5TcE8yUgRzcG8yEi8KCWhlYXJ0UmF0ZRgIIAEoCzIRLnhpYW9taS5IZWFydFJhdGVS'
        'CWhlYXJ0UmF0ZRJEChBzdGFuZGluZ1JlbWluZGVyGAkgASgLMhgueGlhb21pLlN0YW5kaW5nUm'
        'VtaW5kZXJSEHN0YW5kaW5nUmVtaW5kZXISJgoGc3RyZXNzGAogASgLMg4ueGlhb21pLlN0cmVz'
        'c1IGc3RyZXNzEkQKEGdvYWxOb3RpZmljYXRpb24YDSABKAsyGC54aWFvbWkuR29hbE5vdGlmaW'
        'NhdGlvblIQZ29hbE5vdGlmaWNhdGlvbhI7Cg12aXRhbGl0eVNjb3JlGA4gASgLMhUueGlhb21p'
        'LlZpdGFsaXR5U2NvcmVSDXZpdGFsaXR5U2NvcmUSSgoSd29ya291dFN0YXR1c1dhdGNoGBQgAS'
        'gLMhoueGlhb21pLldvcmtvdXRTdGF0dXNXYXRjaFISd29ya291dFN0YXR1c1dhdGNoElAKFHdv'
        'cmtvdXRTdGF0dXNXYXRjaFYyGBggASgLMhwueGlhb21pLldvcmtvdXRTdGF0dXNXYXRjaFYyUh'
        'R3b3Jrb3V0U3RhdHVzV2F0Y2hWMhJEChB3b3Jrb3V0T3BlbldhdGNoGBkgASgLMhgueGlhb21p'
        'LldvcmtvdXRPcGVuV2F0Y2hSEHdvcmtvdXRPcGVuV2F0Y2gSRAoQd29ya291dE9wZW5SZXBseR'
        'gaIAEoCzIYLnhpYW9taS5Xb3Jrb3V0T3BlblJlcGx5UhB3b3Jrb3V0T3BlblJlcGx5EjUKC2dv'
        'YWxzQ29uZmlnGCYgASgLMhMueGlhb21pLkdvYWxzQ29uZmlnUgtnb2Fsc0NvbmZpZxJBCg93b3'
        'Jrb3V0TG9jYXRpb24YKCABKAsyFy54aWFvbWkuV29ya291dExvY2F0aW9uUg93b3Jrb3V0TG9j'
        'YXRpb24SOwoNcmVhbFRpbWVTdGF0cxgnIAEoCzIVLnhpYW9taS5SZWFsVGltZVN0YXRzUg1yZW'
        'FsVGltZVN0YXRzEj4KDnJhd1NlbnNvckJhdGNoGA8gASgLMhYueGlhb21pLlJhd1NlbnNvckJh'
        'dGNoUg5yYXdTZW5zb3JCYXRjaBJHChF3b3Jrb3V0U3RhdHNQaG9uZRgpIAEoCzIZLnhpYW9taS'
        '5Xb3Jrb3V0U3RhdHNQaG9uZVIRd29ya291dFN0YXRzUGhvbmUSRwoRd29ya291dFN0YXRzV2F0'
        'Y2gYKiABKAsyGS54aWFvbWkuV29ya291dFN0YXRzV2F0Y2hSEXdvcmtvdXRTdGF0c1dhdGNo');

@$core.Deprecated('Use userInfoDescriptor instead')
const UserInfo$json = {
  '1': 'UserInfo',
  '2': [
    {'1': 'height', '3': 1, '4': 1, '5': 13, '10': 'height'},
    {'1': 'weight', '3': 2, '4': 1, '5': 2, '10': 'weight'},
    {'1': 'birthday', '3': 3, '4': 1, '5': 13, '10': 'birthday'},
    {'1': 'gender', '3': 4, '4': 1, '5': 13, '10': 'gender'},
    {'1': 'maxHeartRate', '3': 5, '4': 1, '5': 13, '10': 'maxHeartRate'},
    {'1': 'goalCalories', '3': 6, '4': 1, '5': 13, '10': 'goalCalories'},
    {'1': 'goalSteps', '3': 7, '4': 1, '5': 13, '10': 'goalSteps'},
    {'1': 'goalStanding', '3': 9, '4': 1, '5': 13, '10': 'goalStanding'},
    {'1': 'goalMoving', '3': 11, '4': 1, '5': 13, '10': 'goalMoving'},
  ],
};

/// Descriptor for `UserInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userInfoDescriptor =
    $convert.base64Decode('CghVc2VySW5mbxIWCgZoZWlnaHQYASABKA1SBmhlaWdodBIWCgZ3ZWlnaHQYAiABKAJSBndlaW'
        'dodBIaCghiaXJ0aGRheRgDIAEoDVIIYmlydGhkYXkSFgoGZ2VuZGVyGAQgASgNUgZnZW5kZXIS'
        'IgoMbWF4SGVhcnRSYXRlGAUgASgNUgxtYXhIZWFydFJhdGUSIgoMZ29hbENhbG9yaWVzGAYgAS'
        'gNUgxnb2FsQ2Fsb3JpZXMSHAoJZ29hbFN0ZXBzGAcgASgNUglnb2FsU3RlcHMSIgoMZ29hbFN0'
        'YW5kaW5nGAkgASgNUgxnb2FsU3RhbmRpbmcSHgoKZ29hbE1vdmluZxgLIAEoDVIKZ29hbE1vdm'
        'luZw==');

@$core.Deprecated('Use activitySyncRequestTodayDescriptor instead')
const ActivitySyncRequestToday$json = {
  '1': 'ActivitySyncRequestToday',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 1, '5': 13, '10': 'unknown1'},
  ],
};

/// Descriptor for `ActivitySyncRequestToday`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activitySyncRequestTodayDescriptor =
    $convert.base64Decode('ChhBY3Rpdml0eVN5bmNSZXF1ZXN0VG9kYXkSGgoIdW5rbm93bjEYASABKA1SCHVua25vd24x');

@$core.Deprecated('Use spO2Descriptor instead')
const SpO2$json = {
  '1': 'SpO2',
  '2': [
    {'1': 'allDayCapable', '3': 1, '4': 1, '5': 13, '10': 'allDayCapable'},
    {'1': 'mode', '3': 2, '4': 1, '5': 14, '6': '.xiaomi.Spo2Mode', '10': 'mode'},
    {'1': 'interval', '3': 3, '4': 1, '5': 13, '10': 'interval'},
    {'1': 'alarmLow', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.Spo2AlarmLow', '10': 'alarmLow'},
  ],
};

/// Descriptor for `SpO2`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spO2Descriptor =
    $convert.base64Decode('CgRTcE8yEiQKDWFsbERheUNhcGFibGUYASABKA1SDWFsbERheUNhcGFibGUSJAoEbW9kZRgCIA'
        'EoDjIQLnhpYW9taS5TcG8yTW9kZVIEbW9kZRIaCghpbnRlcnZhbBgDIAEoDVIIaW50ZXJ2YWwS'
        'MAoIYWxhcm1Mb3cYBCABKAsyFC54aWFvbWkuU3BvMkFsYXJtTG93UghhbGFybUxvdw==');

@$core.Deprecated('Use spo2AlarmLowDescriptor instead')
const Spo2AlarmLow$json = {
  '1': 'Spo2AlarmLow',
  '2': [
    {'1': 'alarmLowEnabled', '3': 1, '4': 1, '5': 8, '10': 'alarmLowEnabled'},
    {'1': 'alarmLowThreshold', '3': 2, '4': 1, '5': 13, '10': 'alarmLowThreshold'},
  ],
};

/// Descriptor for `Spo2AlarmLow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spo2AlarmLowDescriptor =
    $convert.base64Decode('CgxTcG8yQWxhcm1Mb3cSKAoPYWxhcm1Mb3dFbmFibGVkGAEgASgIUg9hbGFybUxvd0VuYWJsZW'
        'QSLAoRYWxhcm1Mb3dUaHJlc2hvbGQYAiABKA1SEWFsYXJtTG93VGhyZXNob2xk');

@$core.Deprecated('Use heartRateDescriptor instead')
const HeartRate$json = {
  '1': 'HeartRate',
  '2': [
    {'1': 'disabled', '3': 1, '4': 1, '5': 8, '10': 'disabled'},
    {'1': 'interval', '3': 2, '4': 1, '5': 13, '10': 'interval'},
    {'1': 'alarmHighEnabled', '3': 3, '4': 1, '5': 8, '10': 'alarmHighEnabled'},
    {'1': 'alarmHighThreshold', '3': 4, '4': 1, '5': 13, '10': 'alarmHighThreshold'},
    {'1': 'advancedMonitoring', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.AdvancedMonitoring', '10': 'advancedMonitoring'},
    {'1': 'unknown7', '3': 7, '4': 1, '5': 13, '10': 'unknown7'},
    {'1': 'heartRateAlarmLow', '3': 8, '4': 1, '5': 11, '6': '.xiaomi.HeartRateAlarmLow', '10': 'heartRateAlarmLow'},
    {'1': 'breathingScore', '3': 9, '4': 1, '5': 13, '10': 'breathingScore'},
    {'1': 'irregularRhythmAlert', '3': 10, '4': 1, '5': 13, '10': 'irregularRhythmAlert'},
    {'1': 'sleepRespiratoryRate', '3': 11, '4': 1, '5': 13, '10': 'sleepRespiratoryRate'},
  ],
};

/// Descriptor for `HeartRate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List heartRateDescriptor =
    $convert.base64Decode('CglIZWFydFJhdGUSGgoIZGlzYWJsZWQYASABKAhSCGRpc2FibGVkEhoKCGludGVydmFsGAIgAS'
        'gNUghpbnRlcnZhbBIqChBhbGFybUhpZ2hFbmFibGVkGAMgASgIUhBhbGFybUhpZ2hFbmFibGVk'
        'Ei4KEmFsYXJtSGlnaFRocmVzaG9sZBgEIAEoDVISYWxhcm1IaWdoVGhyZXNob2xkEkoKEmFkdm'
        'FuY2VkTW9uaXRvcmluZxgFIAEoCzIaLnhpYW9taS5BZHZhbmNlZE1vbml0b3JpbmdSEmFkdmFu'
        'Y2VkTW9uaXRvcmluZxIaCgh1bmtub3duNxgHIAEoDVIIdW5rbm93bjcSRwoRaGVhcnRSYXRlQW'
        'xhcm1Mb3cYCCABKAsyGS54aWFvbWkuSGVhcnRSYXRlQWxhcm1Mb3dSEWhlYXJ0UmF0ZUFsYXJt'
        'TG93EiYKDmJyZWF0aGluZ1Njb3JlGAkgASgNUg5icmVhdGhpbmdTY29yZRIyChRpcnJlZ3VsYX'
        'JSaHl0aG1BbGVydBgKIAEoDVIUaXJyZWd1bGFyUmh5dGhtQWxlcnQSMgoUc2xlZXBSZXNwaXJh'
        'dG9yeVJhdGUYCyABKA1SFHNsZWVwUmVzcGlyYXRvcnlSYXRl');

@$core.Deprecated('Use advancedMonitoringDescriptor instead')
const AdvancedMonitoring$json = {
  '1': 'AdvancedMonitoring',
  '2': [
    {'1': 'enabled', '3': 1, '4': 2, '5': 8, '10': 'enabled'},
  ],
};

/// Descriptor for `AdvancedMonitoring`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List advancedMonitoringDescriptor =
    $convert.base64Decode('ChJBZHZhbmNlZE1vbml0b3JpbmcSGAoHZW5hYmxlZBgBIAIoCFIHZW5hYmxlZA==');

@$core.Deprecated('Use heartRateAlarmLowDescriptor instead')
const HeartRateAlarmLow$json = {
  '1': 'HeartRateAlarmLow',
  '2': [
    {'1': 'alarmLowEnabled', '3': 1, '4': 1, '5': 8, '10': 'alarmLowEnabled'},
    {'1': 'alarmLowThreshold', '3': 2, '4': 1, '5': 13, '10': 'alarmLowThreshold'},
  ],
};

/// Descriptor for `HeartRateAlarmLow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List heartRateAlarmLowDescriptor =
    $convert.base64Decode('ChFIZWFydFJhdGVBbGFybUxvdxIoCg9hbGFybUxvd0VuYWJsZWQYASABKAhSD2FsYXJtTG93RW'
        '5hYmxlZBIsChFhbGFybUxvd1RocmVzaG9sZBgCIAEoDVIRYWxhcm1Mb3dUaHJlc2hvbGQ=');

@$core.Deprecated('Use standingReminderDescriptor instead')
const StandingReminder$json = {
  '1': 'StandingReminder',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'start', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'start'},
    {'1': 'end', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'end'},
    {'1': 'dnd', '3': 4, '4': 1, '5': 8, '10': 'dnd'},
    {'1': 'dndStart', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'dndStart'},
    {'1': 'dndEnd', '3': 7, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'dndEnd'},
  ],
};

/// Descriptor for `StandingReminder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List standingReminderDescriptor =
    $convert.base64Decode('ChBTdGFuZGluZ1JlbWluZGVyEhgKB2VuYWJsZWQYASABKAhSB2VuYWJsZWQSKAoFc3RhcnQYAi'
        'ABKAsyEi54aWFvbWkuSG91ck1pbnV0ZVIFc3RhcnQSJAoDZW5kGAMgASgLMhIueGlhb21pLkhv'
        'dXJNaW51dGVSA2VuZBIQCgNkbmQYBCABKAhSA2RuZBIuCghkbmRTdGFydBgGIAEoCzISLnhpYW'
        '9taS5Ib3VyTWludXRlUghkbmRTdGFydBIqCgZkbmRFbmQYByABKAsyEi54aWFvbWkuSG91ck1p'
        'bnV0ZVIGZG5kRW5k');

@$core.Deprecated('Use stressDescriptor instead')
const Stress$json = {
  '1': 'Stress',
  '2': [
    {'1': 'allDayTracking', '3': 1, '4': 1, '5': 8, '10': 'allDayTracking'},
    {'1': 'relaxReminder', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.RelaxReminder', '10': 'relaxReminder'},
  ],
};

/// Descriptor for `Stress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List stressDescriptor =
    $convert.base64Decode('CgZTdHJlc3MSJgoOYWxsRGF5VHJhY2tpbmcYASABKAhSDmFsbERheVRyYWNraW5nEjsKDXJlbG'
        'F4UmVtaW5kZXIYAiABKAsyFS54aWFvbWkuUmVsYXhSZW1pbmRlclINcmVsYXhSZW1pbmRlcg==');

@$core.Deprecated('Use goalNotificationDescriptor instead')
const GoalNotification$json = {
  '1': 'GoalNotification',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `GoalNotification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List goalNotificationDescriptor =
    $convert.base64Decode('ChBHb2FsTm90aWZpY2F0aW9uEhgKB2VuYWJsZWQYASABKAhSB2VuYWJsZWQSGgoIdW5rbm93bj'
        'IYAiABKA1SCHVua25vd24y');

@$core.Deprecated('Use relaxReminderDescriptor instead')
const RelaxReminder$json = {
  '1': 'RelaxReminder',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `RelaxReminder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List relaxReminderDescriptor =
    $convert.base64Decode('Cg1SZWxheFJlbWluZGVyEhgKB2VuYWJsZWQYASABKAhSB2VuYWJsZWQSGgoIdW5rbm93bjIYAi'
        'ABKA1SCHVua25vd24y');

@$core.Deprecated('Use vitalityScoreDescriptor instead')
const VitalityScore$json = {
  '1': 'VitalityScore',
  '2': [
    {'1': 'sevenDay', '3': 1, '4': 1, '5': 8, '10': 'sevenDay'},
    {'1': 'dailyProgress', '3': 2, '4': 1, '5': 8, '10': 'dailyProgress'},
  ],
};

/// Descriptor for `VitalityScore`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vitalityScoreDescriptor =
    $convert.base64Decode('Cg1WaXRhbGl0eVNjb3JlEhoKCHNldmVuRGF5GAEgASgIUghzZXZlbkRheRIkCg1kYWlseVByb2'
        'dyZXNzGAIgASgIUg1kYWlseVByb2dyZXNz');

@$core.Deprecated('Use workoutStatusWatchDescriptor instead')
const WorkoutStatusWatch$json = {
  '1': 'WorkoutStatusWatch',
  '2': [
    {'1': 'timestamp', '3': 1, '4': 1, '5': 13, '10': 'timestamp'},
    {'1': 'sportInfo', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.WorkoutStatusWatchSport', '10': 'sportInfo'},
    {'1': 'sport', '3': 3, '4': 1, '5': 13, '10': 'sport'},
    {'1': 'status', '3': 4, '4': 1, '5': 13, '10': 'status'},
    {'1': 'activityFileIds', '3': 5, '4': 1, '5': 12, '10': 'activityFileIds'},
    {'1': 'supportedVersions', '3': 6, '4': 1, '5': 13, '10': 'supportedVersions'},
    {'1': 'unknown10', '3': 10, '4': 1, '5': 13, '10': 'unknown10'},
  ],
};

/// Descriptor for `WorkoutStatusWatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatusWatchDescriptor =
    $convert.base64Decode('ChJXb3Jrb3V0U3RhdHVzV2F0Y2gSHAoJdGltZXN0YW1wGAEgASgNUgl0aW1lc3RhbXASPQoJc3'
        'BvcnRJbmZvGAIgASgLMh8ueGlhb21pLldvcmtvdXRTdGF0dXNXYXRjaFNwb3J0UglzcG9ydElu'
        'Zm8SFAoFc3BvcnQYAyABKA1SBXNwb3J0EhYKBnN0YXR1cxgEIAEoDVIGc3RhdHVzEigKD2FjdG'
        'l2aXR5RmlsZUlkcxgFIAEoDFIPYWN0aXZpdHlGaWxlSWRzEiwKEXN1cHBvcnRlZFZlcnNpb25z'
        'GAYgASgNUhFzdXBwb3J0ZWRWZXJzaW9ucxIcCgl1bmtub3duMTAYCiABKA1SCXVua25vd24xMA'
        '==');

@$core.Deprecated('Use workoutStatusWatchSportDescriptor instead')
const WorkoutStatusWatchSport$json = {
  '1': 'WorkoutStatusWatchSport',
  '2': [
    {'1': 'tzOffsetQuarterHours', '3': 1, '4': 1, '5': 17, '10': 'tzOffsetQuarterHours'},
  ],
};

/// Descriptor for `WorkoutStatusWatchSport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatusWatchSportDescriptor =
    $convert.base64Decode('ChdXb3Jrb3V0U3RhdHVzV2F0Y2hTcG9ydBIyChR0ek9mZnNldFF1YXJ0ZXJIb3VycxgBIAEoEV'
        'IUdHpPZmZzZXRRdWFydGVySG91cnM=');

@$core.Deprecated('Use workoutOpenWatchDescriptor instead')
const WorkoutOpenWatch$json = {
  '1': 'WorkoutOpenWatch',
  '2': [
    {'1': 'sport', '3': 1, '4': 1, '5': 13, '10': 'sport'},
    {'1': 'supportedVersions', '3': 2, '4': 1, '5': 13, '10': 'supportedVersions'},
    {'1': 'mainSport', '3': 3, '4': 1, '5': 13, '10': 'mainSport'},
  ],
};

/// Descriptor for `WorkoutOpenWatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutOpenWatchDescriptor =
    $convert.base64Decode('ChBXb3Jrb3V0T3BlbldhdGNoEhQKBXNwb3J0GAEgASgNUgVzcG9ydBIsChFzdXBwb3J0ZWRWZX'
        'JzaW9ucxgCIAEoDVIRc3VwcG9ydGVkVmVyc2lvbnMSHAoJbWFpblNwb3J0GAMgASgNUgltYWlu'
        'U3BvcnQ=');

@$core.Deprecated('Use workoutOpenReplyDescriptor instead')
const WorkoutOpenReply$json = {
  '1': 'WorkoutOpenReply',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 13, '10': 'code'},
    {'1': 'selectedVersion', '3': 2, '4': 1, '5': 13, '10': 'selectedVersion'},
    {'1': 'gpsAccuracy', '3': 3, '4': 1, '5': 13, '10': 'gpsAccuracy'},
  ],
};

/// Descriptor for `WorkoutOpenReply`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutOpenReplyDescriptor =
    $convert.base64Decode('ChBXb3Jrb3V0T3BlblJlcGx5EhIKBGNvZGUYASABKA1SBGNvZGUSKAoPc2VsZWN0ZWRWZXJzaW'
        '9uGAIgASgNUg9zZWxlY3RlZFZlcnNpb24SIAoLZ3BzQWNjdXJhY3kYAyABKA1SC2dwc0FjY3Vy'
        'YWN5');

@$core.Deprecated('Use goalsConfigDescriptor instead')
const GoalsConfig$json = {
  '1': 'GoalsConfig',
  '2': [
    {'1': 'currentGoals', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.Goal', '10': 'currentGoals'},
    {'1': 'supportedGoals', '3': 2, '4': 3, '5': 11, '6': '.xiaomi.Goal', '10': 'supportedGoals'},
  ],
};

/// Descriptor for `GoalsConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List goalsConfigDescriptor =
    $convert.base64Decode('CgtHb2Fsc0NvbmZpZxIwCgxjdXJyZW50R29hbHMYASADKAsyDC54aWFvbWkuR29hbFIMY3Vycm'
        'VudEdvYWxzEjQKDnN1cHBvcnRlZEdvYWxzGAIgAygLMgwueGlhb21pLkdvYWxSDnN1cHBvcnRl'
        'ZEdvYWxz');

@$core.Deprecated('Use goalDescriptor instead')
const Goal$json = {
  '1': 'Goal',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `Goal`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List goalDescriptor = $convert.base64Decode('CgRHb2FsEg4KAmlkGAEgASgNUgJpZA==');

@$core.Deprecated('Use workoutLocationDescriptor instead')
const WorkoutLocation$json = {
  '1': 'WorkoutLocation',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 1, '5': 13, '10': 'unknown1'},
    {'1': 'timestamp', '3': 2, '4': 1, '5': 13, '10': 'timestamp'},
    {'1': 'longitude', '3': 3, '4': 1, '5': 1, '10': 'longitude'},
    {'1': 'latitude', '3': 4, '4': 1, '5': 1, '10': 'latitude'},
    {'1': 'altitude', '3': 5, '4': 1, '5': 1, '10': 'altitude'},
    {'1': 'speed', '3': 6, '4': 1, '5': 2, '10': 'speed'},
    {'1': 'bearing', '3': 7, '4': 1, '5': 2, '10': 'bearing'},
    {'1': 'horizontalAccuracy', '3': 8, '4': 1, '5': 2, '10': 'horizontalAccuracy'},
    {'1': 'verticalAccuracy', '3': 9, '4': 1, '5': 2, '10': 'verticalAccuracy'},
  ],
};

/// Descriptor for `WorkoutLocation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutLocationDescriptor =
    $convert.base64Decode('Cg9Xb3Jrb3V0TG9jYXRpb24SGgoIdW5rbm93bjEYASABKA1SCHVua25vd24xEhwKCXRpbWVzdG'
        'FtcBgCIAEoDVIJdGltZXN0YW1wEhwKCWxvbmdpdHVkZRgDIAEoAVIJbG9uZ2l0dWRlEhoKCGxh'
        'dGl0dWRlGAQgASgBUghsYXRpdHVkZRIaCghhbHRpdHVkZRgFIAEoAVIIYWx0aXR1ZGUSFAoFc3'
        'BlZWQYBiABKAJSBXNwZWVkEhgKB2JlYXJpbmcYByABKAJSB2JlYXJpbmcSLgoSaG9yaXpvbnRh'
        'bEFjY3VyYWN5GAggASgCUhJob3Jpem9udGFsQWNjdXJhY3kSKgoQdmVydGljYWxBY2N1cmFjeR'
        'gJIAEoAlIQdmVydGljYWxBY2N1cmFjeQ==');

@$core.Deprecated('Use workoutStatusWatchV2Descriptor instead')
const WorkoutStatusWatchV2$json = {
  '1': 'WorkoutStatusWatchV2',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 13, '10': 'status'},
    {'1': 'timestamp', '3': 2, '4': 1, '5': 13, '10': 'timestamp'},
    {'1': 'sport', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.WorkoutStatusWatchV2Sport', '10': 'sport'},
    {'1': 'unknown7', '3': 7, '4': 1, '5': 13, '10': 'unknown7'},
  ],
};

/// Descriptor for `WorkoutStatusWatchV2`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatusWatchV2Descriptor =
    $convert.base64Decode('ChRXb3Jrb3V0U3RhdHVzV2F0Y2hWMhIWCgZzdGF0dXMYASABKA1SBnN0YXR1cxIcCgl0aW1lc3'
        'RhbXAYAiABKA1SCXRpbWVzdGFtcBI3CgVzcG9ydBgDIAEoCzIhLnhpYW9taS5Xb3Jrb3V0U3Rh'
        'dHVzV2F0Y2hWMlNwb3J0UgVzcG9ydBIaCgh1bmtub3duNxgHIAEoDVIIdW5rbm93bjc=');

@$core.Deprecated('Use workoutStatusWatchV2SportDescriptor instead')
const WorkoutStatusWatchV2Sport$json = {
  '1': 'WorkoutStatusWatchV2Sport',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 13, '10': 'type'},
  ],
};

/// Descriptor for `WorkoutStatusWatchV2Sport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatusWatchV2SportDescriptor =
    $convert.base64Decode('ChlXb3Jrb3V0U3RhdHVzV2F0Y2hWMlNwb3J0EhIKBHR5cGUYASABKA1SBHR5cGU=');

@$core.Deprecated('Use realTimeStatsDescriptor instead')
const RealTimeStats$json = {
  '1': 'RealTimeStats',
  '2': [
    {'1': 'steps', '3': 1, '4': 1, '5': 13, '10': 'steps'},
    {'1': 'calories', '3': 2, '4': 1, '5': 13, '10': 'calories'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
    {'1': 'heartRate', '3': 4, '4': 1, '5': 13, '10': 'heartRate'},
    {'1': 'unknown5', '3': 5, '4': 1, '5': 13, '10': 'unknown5'},
    {'1': 'standingHours', '3': 6, '4': 1, '5': 13, '10': 'standingHours'},
  ],
};

/// Descriptor for `RealTimeStats`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List realTimeStatsDescriptor =
    $convert.base64Decode('Cg1SZWFsVGltZVN0YXRzEhQKBXN0ZXBzGAEgASgNUgVzdGVwcxIaCghjYWxvcmllcxgCIAEoDV'
        'IIY2Fsb3JpZXMSGgoIdW5rbm93bjMYAyABKA1SCHVua25vd24zEhwKCWhlYXJ0UmF0ZRgEIAEo'
        'DVIJaGVhcnRSYXRlEhoKCHVua25vd241GAUgASgNUgh1bmtub3duNRIkCg1zdGFuZGluZ0hvdX'
        'JzGAYgASgNUg1zdGFuZGluZ0hvdXJz');

@$core.Deprecated('Use axisSensorDescriptor instead')
const AxisSensor$json = {
  '1': 'AxisSensor',
  '2': [
    {'1': 'timestamp', '3': 1, '4': 1, '5': 4, '10': 'timestamp'},
    {'1': 'x', '3': 2, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 3, '4': 1, '5': 2, '10': 'y'},
    {'1': 'z', '3': 4, '4': 1, '5': 2, '10': 'z'},
  ],
};

/// Descriptor for `AxisSensor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List axisSensorDescriptor =
    $convert.base64Decode('CgpBeGlzU2Vuc29yEhwKCXRpbWVzdGFtcBgBIAEoBFIJdGltZXN0YW1wEgwKAXgYAiABKAJSAX'
        'gSDAoBeRgDIAEoAlIBeRIMCgF6GAQgASgCUgF6');

@$core.Deprecated('Use rawSensorBatchDescriptor instead')
const RawSensorBatch$json = {
  '1': 'RawSensorBatch',
  '2': [
    {'1': 'accel', '3': 5, '4': 3, '5': 11, '6': '.xiaomi.AxisSensor', '10': 'accel'},
    {'1': 'gyro', '3': 6, '4': 3, '5': 11, '6': '.xiaomi.AxisSensor', '10': 'gyro'},
  ],
};

/// Descriptor for `RawSensorBatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rawSensorBatchDescriptor =
    $convert.base64Decode('Cg5SYXdTZW5zb3JCYXRjaBIoCgVhY2NlbBgFIAMoCzISLnhpYW9taS5BeGlzU2Vuc29yUgVhY2'
        'NlbBImCgRneXJvGAYgAygLMhIueGlhb21pLkF4aXNTZW5zb3JSBGd5cm8=');

@$core.Deprecated('Use workoutStatsPhoneDescriptor instead')
const WorkoutStatsPhone$json = {
  '1': 'WorkoutStatsPhone',
  '2': [
    {'1': 'durationSeconds', '3': 1, '4': 1, '5': 13, '10': 'durationSeconds'},
    {'1': 'heartRate', '3': 2, '4': 1, '5': 13, '10': 'heartRate'},
    {'1': 'calories', '3': 3, '4': 1, '5': 13, '10': 'calories'},
    {'1': 'distance', '3': 4, '4': 1, '5': 13, '10': 'distance'},
  ],
};

/// Descriptor for `WorkoutStatsPhone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatsPhoneDescriptor =
    $convert.base64Decode('ChFXb3Jrb3V0U3RhdHNQaG9uZRIoCg9kdXJhdGlvblNlY29uZHMYASABKA1SD2R1cmF0aW9uU2'
        'Vjb25kcxIcCgloZWFydFJhdGUYAiABKA1SCWhlYXJ0UmF0ZRIaCghjYWxvcmllcxgDIAEoDVII'
        'Y2Fsb3JpZXMSGgoIZGlzdGFuY2UYBCABKA1SCGRpc3RhbmNl');

@$core.Deprecated('Use workoutStatsWatchDescriptor instead')
const WorkoutStatsWatch$json = {
  '1': 'WorkoutStatsWatch',
  '2': [
    {'1': 'heartRate', '3': 1, '4': 1, '5': 13, '10': 'heartRate'},
    {'1': 'calories', '3': 2, '4': 1, '5': 13, '10': 'calories'},
    {'1': 'steps', '3': 3, '4': 1, '5': 13, '10': 'steps'},
    {'1': 'distance', '3': 4, '4': 1, '5': 13, '10': 'distance'},
  ],
};

/// Descriptor for `WorkoutStatsWatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutStatsWatchDescriptor =
    $convert.base64Decode('ChFXb3Jrb3V0U3RhdHNXYXRjaBIcCgloZWFydFJhdGUYASABKA1SCWhlYXJ0UmF0ZRIaCghjYW'
        'xvcmllcxgCIAEoDVIIY2Fsb3JpZXMSFAoFc3RlcHMYAyABKA1SBXN0ZXBzEhoKCGRpc3RhbmNl'
        'GAQgASgNUghkaXN0YW5jZQ==');
