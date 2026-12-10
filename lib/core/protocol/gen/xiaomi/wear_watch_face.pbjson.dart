// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_watch_face.proto.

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

@$core.Deprecated('Use watchfaceDescriptor instead')
const Watchface$json = {
  '1': 'Watchface',
  '2': [
    {'1': 'watchfaceList', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.WatchfaceList', '10': 'watchfaceList'},
    {'1': 'watchfaceId', '3': 2, '4': 1, '5': 9, '10': 'watchfaceId'},
    {'1': 'ack', '3': 4, '4': 1, '5': 13, '10': 'ack'},
    {'1': 'installStatus', '3': 5, '4': 1, '5': 13, '10': 'installStatus'},
    {
      '1': 'watchfaceInstallStart',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.WatchfaceInstallStart',
      '10': 'watchfaceInstallStart'
    },
    {
      '1': 'watchfaceInstallFinish',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.WatchfaceInstallFinish',
      '10': 'watchfaceInstallFinish'
    },
  ],
};

/// Descriptor for `Watchface`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchfaceDescriptor =
    $convert.base64Decode('CglXYXRjaGZhY2USOwoNd2F0Y2hmYWNlTGlzdBgBIAEoCzIVLnhpYW9taS5XYXRjaGZhY2VMaX'
        'N0Ug13YXRjaGZhY2VMaXN0EiAKC3dhdGNoZmFjZUlkGAIgASgJUgt3YXRjaGZhY2VJZBIQCgNh'
        'Y2sYBCABKA1SA2FjaxIkCg1pbnN0YWxsU3RhdHVzGAUgASgNUg1pbnN0YWxsU3RhdHVzElMKFX'
        'dhdGNoZmFjZUluc3RhbGxTdGFydBgGIAEoCzIdLnhpYW9taS5XYXRjaGZhY2VJbnN0YWxsU3Rh'
        'cnRSFXdhdGNoZmFjZUluc3RhbGxTdGFydBJWChZ3YXRjaGZhY2VJbnN0YWxsRmluaXNoGAcgAS'
        'gLMh4ueGlhb21pLldhdGNoZmFjZUluc3RhbGxGaW5pc2hSFndhdGNoZmFjZUluc3RhbGxGaW5p'
        'c2g=');

@$core.Deprecated('Use watchfaceListDescriptor instead')
const WatchfaceList$json = {
  '1': 'WatchfaceList',
  '2': [
    {'1': 'watchface', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WatchfaceInfo', '10': 'watchface'},
  ],
};

/// Descriptor for `WatchfaceList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchfaceListDescriptor =
    $convert.base64Decode('Cg1XYXRjaGZhY2VMaXN0EjMKCXdhdGNoZmFjZRgBIAMoCzIVLnhpYW9taS5XYXRjaGZhY2VJbm'
        'ZvUgl3YXRjaGZhY2U=');

@$core.Deprecated('Use watchfaceInfoDescriptor instead')
const WatchfaceInfo$json = {
  '1': 'WatchfaceInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'active', '3': 3, '4': 1, '5': 8, '10': 'active'},
    {'1': 'canDelete', '3': 4, '4': 1, '5': 8, '10': 'canDelete'},
    {'1': 'unknown5', '3': 5, '4': 1, '5': 13, '10': 'unknown5'},
    {'1': 'unknown6', '3': 6, '4': 1, '5': 13, '10': 'unknown6'},
    {'1': 'unknown11', '3': 11, '4': 1, '5': 13, '10': 'unknown11'},
  ],
};

/// Descriptor for `WatchfaceInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchfaceInfoDescriptor =
    $convert.base64Decode('Cg1XYXRjaGZhY2VJbmZvEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhYKBm'
        'FjdGl2ZRgDIAEoCFIGYWN0aXZlEhwKCWNhbkRlbGV0ZRgEIAEoCFIJY2FuRGVsZXRlEhoKCHVu'
        'a25vd241GAUgASgNUgh1bmtub3duNRIaCgh1bmtub3duNhgGIAEoDVIIdW5rbm93bjYSHAoJdW'
        '5rbm93bjExGAsgASgNUgl1bmtub3duMTE=');

@$core.Deprecated('Use watchfaceInstallStartDescriptor instead')
const WatchfaceInstallStart$json = {
  '1': 'WatchfaceInstallStart',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'size', '3': 2, '4': 1, '5': 13, '10': 'size'},
  ],
};

/// Descriptor for `WatchfaceInstallStart`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchfaceInstallStartDescriptor =
    $convert.base64Decode('ChVXYXRjaGZhY2VJbnN0YWxsU3RhcnQSDgoCaWQYASABKAlSAmlkEhIKBHNpemUYAiABKA1SBH'
        'NpemU=');

@$core.Deprecated('Use watchfaceInstallFinishDescriptor instead')
const WatchfaceInstallFinish$json = {
  '1': 'WatchfaceInstallFinish',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
    {'1': 'unknown4', '3': 4, '4': 1, '5': 13, '10': 'unknown4'},
  ],
};

/// Descriptor for `WatchfaceInstallFinish`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchfaceInstallFinishDescriptor =
    $convert.base64Decode('ChZXYXRjaGZhY2VJbnN0YWxsRmluaXNoEg4KAmlkGAEgASgJUgJpZBIaCgh1bmtub3duMhgCIA'
        'EoDVIIdW5rbm93bjISGgoIdW5rbm93bjMYAyABKA1SCHVua25vd24zEhoKCHVua25vd240GAQg'
        'ASgNUgh1bmtub3duNA==');
