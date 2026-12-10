// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_mass.proto.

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

@$core.Deprecated('Use dataUploadDescriptor instead')
const DataUpload$json = {
  '1': 'DataUpload',
  '2': [
    {'1': 'dataUploadRequest', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.DataUploadRequest', '10': 'dataUploadRequest'},
    {'1': 'dataUploadAck', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.DataUploadAck', '10': 'dataUploadAck'},
  ],
};

/// Descriptor for `DataUpload`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dataUploadDescriptor =
    $convert.base64Decode('CgpEYXRhVXBsb2FkEkcKEWRhdGFVcGxvYWRSZXF1ZXN0GAEgASgLMhkueGlhb21pLkRhdGFVcG'
        'xvYWRSZXF1ZXN0UhFkYXRhVXBsb2FkUmVxdWVzdBI7Cg1kYXRhVXBsb2FkQWNrGAIgASgLMhUu'
        'eGlhb21pLkRhdGFVcGxvYWRBY2tSDWRhdGFVcGxvYWRBY2s=');

@$core.Deprecated('Use dataUploadRequestDescriptor instead')
const DataUploadRequest$json = {
  '1': 'DataUploadRequest',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 13, '10': 'type'},
    {'1': 'md5sum', '3': 2, '4': 1, '5': 12, '10': 'md5sum'},
    {'1': 'size', '3': 3, '4': 1, '5': 13, '10': 'size'},
  ],
};

/// Descriptor for `DataUploadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dataUploadRequestDescriptor =
    $convert.base64Decode('ChFEYXRhVXBsb2FkUmVxdWVzdBISCgR0eXBlGAEgASgNUgR0eXBlEhYKBm1kNXN1bRgCIAEoDF'
        'IGbWQ1c3VtEhIKBHNpemUYAyABKA1SBHNpemU=');

@$core.Deprecated('Use dataUploadAckDescriptor instead')
const DataUploadAck$json = {
  '1': 'DataUploadAck',
  '2': [
    {'1': 'md5sum', '3': 1, '4': 1, '5': 12, '10': 'md5sum'},
    {'1': 'errno', '3': 2, '4': 1, '5': 13, '10': 'errno'},
    {'1': 'resumePosition', '3': 4, '4': 1, '5': 13, '10': 'resumePosition'},
    {'1': 'chunkSize', '3': 5, '4': 1, '5': 13, '10': 'chunkSize'},
  ],
};

/// Descriptor for `DataUploadAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dataUploadAckDescriptor =
    $convert.base64Decode('Cg1EYXRhVXBsb2FkQWNrEhYKBm1kNXN1bRgBIAEoDFIGbWQ1c3VtEhQKBWVycm5vGAIgASgNUg'
        'VlcnJubxImCg5yZXN1bWVQb3NpdGlvbhgEIAEoDVIOcmVzdW1lUG9zaXRpb24SHAoJY2h1bmtT'
        'aXplGAUgASgNUgljaHVua1NpemU=');
