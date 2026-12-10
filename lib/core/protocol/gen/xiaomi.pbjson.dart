// This is a generated file - do not edit.
//
// Generated from xiaomi.proto.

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

@$core.Deprecated('Use commandDescriptor instead')
const Command$json = {
  '1': 'Command',
  '2': [
    {'1': 'type', '3': 1, '4': 2, '5': 13, '10': 'type'},
    {'1': 'subtype', '3': 2, '4': 1, '5': 13, '10': 'subtype'},
    {'1': 'auth', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.Account', '10': 'auth'},
    {'1': 'system', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.System', '10': 'system'},
    {'1': 'watchface', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.Watchface', '10': 'watchface'},
    {'1': 'health', '3': 10, '4': 1, '5': 11, '6': '.xiaomi.Health', '10': 'health'},
    {'1': 'calendar', '3': 14, '4': 1, '5': 11, '6': '.xiaomi.Calendar', '10': 'calendar'},
    {'1': 'music', '3': 20, '4': 1, '5': 11, '6': '.xiaomi.Music', '10': 'music'},
    {'1': 'notification', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.Notification', '10': 'notification'},
    {'1': 'weather', '3': 12, '4': 1, '5': 11, '6': '.xiaomi.Weather', '10': 'weather'},
    {'1': 'schedule', '3': 19, '4': 1, '5': 11, '6': '.xiaomi.Schedule', '10': 'schedule'},
    {'1': 'rpk', '3': 22, '4': 1, '5': 11, '6': '.xiaomi.Rpk', '10': 'rpk'},
    {'1': 'phonebook', '3': 23, '4': 1, '5': 11, '6': '.xiaomi.Phonebook', '10': 'phonebook'},
    {'1': 'dataUpload', '3': 24, '4': 1, '5': 11, '6': '.xiaomi.DataUpload', '10': 'dataUpload'},
    {'1': 'status', '3': 100, '4': 1, '5': 13, '10': 'status'},
  ],
};

/// Descriptor for `Command`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commandDescriptor =
    $convert.base64Decode('CgdDb21tYW5kEhIKBHR5cGUYASACKA1SBHR5cGUSGAoHc3VidHlwZRgCIAEoDVIHc3VidHlwZR'
        'IjCgRhdXRoGAMgASgLMg8ueGlhb21pLkFjY291bnRSBGF1dGgSJgoGc3lzdGVtGAQgASgLMg4u'
        'eGlhb21pLlN5c3RlbVIGc3lzdGVtEi8KCXdhdGNoZmFjZRgGIAEoCzIRLnhpYW9taS5XYXRjaG'
        'ZhY2VSCXdhdGNoZmFjZRImCgZoZWFsdGgYCiABKAsyDi54aWFvbWkuSGVhbHRoUgZoZWFsdGgS'
        'LAoIY2FsZW5kYXIYDiABKAsyEC54aWFvbWkuQ2FsZW5kYXJSCGNhbGVuZGFyEiMKBW11c2ljGB'
        'QgASgLMg0ueGlhb21pLk11c2ljUgVtdXNpYxI4Cgxub3RpZmljYXRpb24YCSABKAsyFC54aWFv'
        'bWkuTm90aWZpY2F0aW9uUgxub3RpZmljYXRpb24SKQoHd2VhdGhlchgMIAEoCzIPLnhpYW9taS'
        '5XZWF0aGVyUgd3ZWF0aGVyEiwKCHNjaGVkdWxlGBMgASgLMhAueGlhb21pLlNjaGVkdWxlUghz'
        'Y2hlZHVsZRIdCgNycGsYFiABKAsyCy54aWFvbWkuUnBrUgNycGsSLwoJcGhvbmVib29rGBcgAS'
        'gLMhEueGlhb21pLlBob25lYm9va1IJcGhvbmVib29rEjIKCmRhdGFVcGxvYWQYGCABKAsyEi54'
        'aWFvbWkuRGF0YVVwbG9hZFIKZGF0YVVwbG9hZBIWCgZzdGF0dXMYZCABKA1SBnN0YXR1cw==');
