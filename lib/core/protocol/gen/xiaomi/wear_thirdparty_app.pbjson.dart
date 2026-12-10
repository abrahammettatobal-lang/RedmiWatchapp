// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_thirdparty_app.proto.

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

@$core.Deprecated('Use rpkDescriptor instead')
const Rpk$json = {
  '1': 'Rpk',
  '2': [
    {'1': 'rpkList', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.RpkList', '10': 'rpkList'},
    {'1': 'rpkInfo', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.RpkInfo', '10': 'rpkInfo'},
    {'1': 'rpkDel', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.RpkInfoList', '10': 'rpkDel'},
    {'1': 'rpkInstallStart', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.RpkInstallStart', '10': 'rpkInstallStart'},
    {'1': 'rpkLaunch', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.RpkLaunch', '10': 'rpkLaunch'},
    {'1': 'rpkSessionEnd', '3': 8, '4': 1, '5': 11, '6': '.xiaomi.RpkSessionEnd', '10': 'rpkSessionEnd'},
    {'1': 'rpkMessage', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.RpkMessage', '10': 'rpkMessage'},
  ],
};

/// Descriptor for `Rpk`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkDescriptor =
    $convert.base64Decode('CgNScGsSKQoHcnBrTGlzdBgBIAEoCzIPLnhpYW9taS5ScGtMaXN0UgdycGtMaXN0EikKB3Jwa0'
        'luZm8YAiABKAsyDy54aWFvbWkuUnBrSW5mb1IHcnBrSW5mbxIrCgZycGtEZWwYBSABKAsyEy54'
        'aWFvbWkuUnBrSW5mb0xpc3RSBnJwa0RlbBJBCg9ycGtJbnN0YWxsU3RhcnQYAyABKAsyFy54aW'
        'FvbWkuUnBrSW5zdGFsbFN0YXJ0Ug9ycGtJbnN0YWxsU3RhcnQSLwoJcnBrTGF1bmNoGAYgASgL'
        'MhEueGlhb21pLlJwa0xhdW5jaFIJcnBrTGF1bmNoEjsKDXJwa1Nlc3Npb25FbmQYCCABKAsyFS'
        '54aWFvbWkuUnBrU2Vzc2lvbkVuZFINcnBrU2Vzc2lvbkVuZBIyCgpycGtNZXNzYWdlGAkgASgL'
        'MhIueGlhb21pLlJwa01lc3NhZ2VSCnJwa01lc3NhZ2U=');

@$core.Deprecated('Use rpkLaunchDescriptor instead')
const RpkLaunch$json = {
  '1': 'RpkLaunch',
  '2': [
    {'1': 'app', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.RpkInfoList', '10': 'app'},
    {'1': 'wearPackage', '3': 2, '4': 1, '5': 9, '10': 'wearPackage'},
  ],
};

/// Descriptor for `RpkLaunch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkLaunchDescriptor =
    $convert.base64Decode('CglScGtMYXVuY2gSJQoDYXBwGAEgASgLMhMueGlhb21pLlJwa0luZm9MaXN0UgNhcHASIAoLd2'
        'VhclBhY2thZ2UYAiABKAlSC3dlYXJQYWNrYWdl');

@$core.Deprecated('Use rpkSessionEndDescriptor instead')
const RpkSessionEnd$json = {
  '1': 'RpkSessionEnd',
  '2': [
    {'1': 'app', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.RpkInfoList', '10': 'app'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `RpkSessionEnd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkSessionEndDescriptor =
    $convert.base64Decode('Cg1ScGtTZXNzaW9uRW5kEiUKA2FwcBgBIAEoCzITLnhpYW9taS5ScGtJbmZvTGlzdFIDYXBwEh'
        'oKCHVua25vd24yGAIgASgNUgh1bmtub3duMg==');

@$core.Deprecated('Use rpkMessageDescriptor instead')
const RpkMessage$json = {
  '1': 'RpkMessage',
  '2': [
    {'1': 'app', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.RpkInfoList', '10': 'app'},
    {'1': 'payload', '3': 2, '4': 1, '5': 12, '10': 'payload'},
  ],
};

/// Descriptor for `RpkMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkMessageDescriptor =
    $convert.base64Decode('CgpScGtNZXNzYWdlEiUKA2FwcBgBIAEoCzITLnhpYW9taS5ScGtJbmZvTGlzdFIDYXBwEhgKB3'
        'BheWxvYWQYAiABKAxSB3BheWxvYWQ=');

@$core.Deprecated('Use rpkListDescriptor instead')
const RpkList$json = {
  '1': 'RpkList',
  '2': [
    {'1': 'rpkInfo', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.RpkInfoList', '10': 'rpkInfo'},
  ],
};

/// Descriptor for `RpkList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkListDescriptor =
    $convert.base64Decode('CgdScGtMaXN0Ei0KB3Jwa0luZm8YASADKAsyEy54aWFvbWkuUnBrSW5mb0xpc3RSB3Jwa0luZm'
        '8=');

@$core.Deprecated('Use rpkInfoDescriptor instead')
const RpkInfo$json = {
  '1': 'RpkInfo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'size', '3': 3, '4': 1, '5': 13, '10': 'size'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `RpkInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkInfoDescriptor =
    $convert.base64Decode('CgdScGtJbmZvEg4KAmlkGAEgASgJUgJpZBISCgRzaXplGAMgASgNUgRzaXplEhoKCHVua25vd2'
        '4yGAIgASgNUgh1bmtub3duMg==');

@$core.Deprecated('Use rpkInfoListDescriptor instead')
const RpkInfoList$json = {
  '1': 'RpkInfoList',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 5, '4': 1, '5': 9, '10': 'name'},
    {'1': 'sha', '3': 2, '4': 1, '5': 12, '10': 'sha'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
    {'1': 'unknown4', '3': 4, '4': 1, '5': 13, '10': 'unknown4'},
  ],
};

/// Descriptor for `RpkInfoList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkInfoListDescriptor =
    $convert.base64Decode('CgtScGtJbmZvTGlzdBIOCgJpZBgBIAEoCVICaWQSEgoEbmFtZRgFIAEoCVIEbmFtZRIQCgNzaG'
        'EYAiABKAxSA3NoYRIaCgh1bmtub3duMxgDIAEoDVIIdW5rbm93bjMSGgoIdW5rbm93bjQYBCAB'
        'KA1SCHVua25vd240');

@$core.Deprecated('Use rpkInstallStartDescriptor instead')
const RpkInstallStart$json = {
  '1': 'RpkInstallStart',
  '2': [
    {'1': 'cmd', '3': 1, '4': 1, '5': 13, '10': 'cmd'},
  ],
};

/// Descriptor for `RpkInstallStart`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rpkInstallStartDescriptor =
    $convert.base64Decode('Cg9ScGtJbnN0YWxsU3RhcnQSEAoDY21kGAEgASgNUgNjbWQ=');
