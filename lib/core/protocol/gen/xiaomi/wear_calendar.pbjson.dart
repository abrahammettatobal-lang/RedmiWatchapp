// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_calendar.proto.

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

@$core.Deprecated('Use calendarDescriptor instead')
const Calendar$json = {
  '1': 'Calendar',
  '2': [
    {'1': 'calendarSync', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.CalendarInfo.List', '10': 'calendarSync'},
  ],
};

/// Descriptor for `Calendar`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calendarDescriptor =
    $convert.base64Decode('CghDYWxlbmRhchI9CgxjYWxlbmRhclN5bmMYAiABKAsyGS54aWFvbWkuQ2FsZW5kYXJJbmZvLk'
        'xpc3RSDGNhbGVuZGFyU3luYw==');

@$core.Deprecated('Use calendarInfoDescriptor instead')
const CalendarInfo$json = {
  '1': 'CalendarInfo',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'location', '3': 3, '4': 1, '5': 9, '10': 'location'},
    {'1': 'start', '3': 4, '4': 1, '5': 13, '10': 'start'},
    {'1': 'end', '3': 5, '4': 1, '5': 13, '10': 'end'},
    {'1': 'allDay', '3': 6, '4': 1, '5': 8, '10': 'allDay'},
    {'1': 'notifyMinutesBefore', '3': 7, '4': 1, '5': 13, '10': 'notifyMinutesBefore'},
  ],
  '3': [CalendarInfo_List$json],
};

@$core.Deprecated('Use calendarInfoDescriptor instead')
const CalendarInfo_List$json = {
  '1': 'List',
  '2': [
    {'1': 'event', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.CalendarInfo', '10': 'event'},
    {'1': 'disabled', '3': 2, '4': 1, '5': 8, '10': 'disabled'},
  ],
};

/// Descriptor for `CalendarInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calendarInfoDescriptor =
    $convert.base64Decode('CgxDYWxlbmRhckluZm8SFAoFdGl0bGUYASABKAlSBXRpdGxlEiAKC2Rlc2NyaXB0aW9uGAIgAS'
        'gJUgtkZXNjcmlwdGlvbhIaCghsb2NhdGlvbhgDIAEoCVIIbG9jYXRpb24SFAoFc3RhcnQYBCAB'
        'KA1SBXN0YXJ0EhAKA2VuZBgFIAEoDVIDZW5kEhYKBmFsbERheRgGIAEoCFIGYWxsRGF5EjAKE2'
        '5vdGlmeU1pbnV0ZXNCZWZvcmUYByABKA1SE25vdGlmeU1pbnV0ZXNCZWZvcmUaTgoETGlzdBIq'
        'CgVldmVudBgBIAMoCzIULnhpYW9taS5DYWxlbmRhckluZm9SBWV2ZW50EhoKCGRpc2FibGVkGA'
        'IgASgIUghkaXNhYmxlZA==');
