// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_common.proto.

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

@$core.Deprecated('Use hourMinuteDescriptor instead')
const HourMinute$json = {
  '1': 'HourMinute',
  '2': [
    {'1': 'hour', '3': 1, '4': 2, '5': 13, '10': 'hour'},
    {'1': 'minute', '3': 2, '4': 2, '5': 13, '10': 'minute'},
  ],
};

/// Descriptor for `HourMinute`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List hourMinuteDescriptor =
    $convert.base64Decode('CgpIb3VyTWludXRlEhIKBGhvdXIYASACKA1SBGhvdXISFgoGbWludXRlGAIgAigNUgZtaW51dG'
        'U=');

@$core.Deprecated('Use dateDescriptor instead')
const Date$json = {
  '1': 'Date',
  '2': [
    {'1': 'year', '3': 1, '4': 2, '5': 13, '10': 'year'},
    {'1': 'month', '3': 2, '4': 2, '5': 13, '10': 'month'},
    {'1': 'day', '3': 3, '4': 2, '5': 13, '10': 'day'},
  ],
};

/// Descriptor for `Date`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dateDescriptor =
    $convert.base64Decode('CgREYXRlEhIKBHllYXIYASACKA1SBHllYXISFAoFbW9udGgYAiACKA1SBW1vbnRoEhAKA2RheR'
        'gDIAIoDVIDZGF5');

@$core.Deprecated('Use timeDescriptor instead')
const Time$json = {
  '1': 'Time',
  '2': [
    {'1': 'hour', '3': 1, '4': 2, '5': 13, '10': 'hour'},
    {'1': 'minute', '3': 2, '4': 2, '5': 13, '10': 'minute'},
    {'1': 'second', '3': 3, '4': 1, '5': 13, '10': 'second'},
    {'1': 'millisecond', '3': 4, '4': 1, '5': 13, '10': 'millisecond'},
  ],
};

/// Descriptor for `Time`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timeDescriptor =
    $convert.base64Decode('CgRUaW1lEhIKBGhvdXIYASACKA1SBGhvdXISFgoGbWludXRlGAIgAigNUgZtaW51dGUSFgoGc2'
        'Vjb25kGAMgASgNUgZzZWNvbmQSIAoLbWlsbGlzZWNvbmQYBCABKA1SC21pbGxpc2Vjb25k');

@$core.Deprecated('Use timeZoneDescriptor instead')
const TimeZone$json = {
  '1': 'TimeZone',
  '2': [
    {'1': 'zoneOffset', '3': 1, '4': 1, '5': 17, '10': 'zoneOffset'},
    {'1': 'dstOffset', '3': 2, '4': 1, '5': 17, '10': 'dstOffset'},
    {'1': 'name', '3': 3, '4': 2, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `TimeZone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timeZoneDescriptor =
    $convert.base64Decode('CghUaW1lWm9uZRIeCgp6b25lT2Zmc2V0GAEgASgRUgp6b25lT2Zmc2V0EhwKCWRzdE9mZnNldB'
        'gCIAEoEVIJZHN0T2Zmc2V0EhIKBG5hbWUYAyACKAlSBG5hbWU=');
