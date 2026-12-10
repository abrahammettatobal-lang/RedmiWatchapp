// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_media.proto.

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

@$core.Deprecated('Use musicDescriptor instead')
const Music$json = {
  '1': 'Music',
  '2': [
    {'1': 'musicInfo', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.MusicInfo', '10': 'musicInfo'},
    {'1': 'mediaKey', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.MediaKey', '10': 'mediaKey'},
  ],
};

/// Descriptor for `Music`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List musicDescriptor =
    $convert.base64Decode('CgVNdXNpYxIvCgltdXNpY0luZm8YASABKAsyES54aWFvbWkuTXVzaWNJbmZvUgltdXNpY0luZm'
        '8SLAoIbWVkaWFLZXkYAiABKAsyEC54aWFvbWkuTWVkaWFLZXlSCG1lZGlhS2V5');

@$core.Deprecated('Use musicInfoDescriptor instead')
const MusicInfo$json = {
  '1': 'MusicInfo',
  '2': [
    {'1': 'state', '3': 1, '4': 2, '5': 13, '10': 'state'},
    {'1': 'volume', '3': 2, '4': 1, '5': 13, '10': 'volume'},
    {'1': 'track', '3': 4, '4': 1, '5': 9, '10': 'track'},
    {'1': 'artist', '3': 5, '4': 1, '5': 9, '10': 'artist'},
    {'1': 'position', '3': 6, '4': 1, '5': 13, '10': 'position'},
    {'1': 'duration', '3': 7, '4': 1, '5': 13, '10': 'duration'},
  ],
};

/// Descriptor for `MusicInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List musicInfoDescriptor =
    $convert.base64Decode('CglNdXNpY0luZm8SFAoFc3RhdGUYASACKA1SBXN0YXRlEhYKBnZvbHVtZRgCIAEoDVIGdm9sdW'
        '1lEhQKBXRyYWNrGAQgASgJUgV0cmFjaxIWCgZhcnRpc3QYBSABKAlSBmFydGlzdBIaCghwb3Np'
        'dGlvbhgGIAEoDVIIcG9zaXRpb24SGgoIZHVyYXRpb24YByABKA1SCGR1cmF0aW9u');

@$core.Deprecated('Use mediaKeyDescriptor instead')
const MediaKey$json = {
  '1': 'MediaKey',
  '2': [
    {'1': 'key', '3': 1, '4': 2, '5': 13, '10': 'key'},
    {'1': 'volume', '3': 2, '4': 1, '5': 13, '10': 'volume'},
  ],
};

/// Descriptor for `MediaKey`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mediaKeyDescriptor =
    $convert.base64Decode('CghNZWRpYUtleRIQCgNrZXkYASACKA1SA2tleRIWCgZ2b2x1bWUYAiABKA1SBnZvbHVtZQ==');
