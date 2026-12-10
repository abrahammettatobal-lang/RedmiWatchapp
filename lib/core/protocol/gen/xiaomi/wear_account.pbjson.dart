// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_account.proto.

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

@$core.Deprecated('Use accountDescriptor instead')
const Account$json = {
  '1': 'Account',
  '2': [
    {'1': 'userId', '3': 7, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'status', '3': 8, '4': 1, '5': 13, '10': 'status'},
    {'1': 'appVerify', '3': 30, '4': 1, '5': 11, '6': '.xiaomi.Auth.AppVerify', '10': 'appVerify'},
    {'1': 'deviceVerify', '3': 31, '4': 1, '5': 11, '6': '.xiaomi.Auth.DeviceVerify', '10': 'deviceVerify'},
    {'1': 'appConfirm', '3': 32, '4': 1, '5': 11, '6': '.xiaomi.Auth.AppConfirm', '10': 'appConfirm'},
    {'1': 'authStep4', '3': 33, '4': 1, '5': 11, '6': '.xiaomi.Auth.DeviceConfirm', '10': 'authStep4'},
  ],
};

/// Descriptor for `Account`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List accountDescriptor =
    $convert.base64Decode('CgdBY2NvdW50EhYKBnVzZXJJZBgHIAEoCVIGdXNlcklkEhYKBnN0YXR1cxgIIAEoDVIGc3RhdH'
        'VzEjQKCWFwcFZlcmlmeRgeIAEoCzIWLnhpYW9taS5BdXRoLkFwcFZlcmlmeVIJYXBwVmVyaWZ5'
        'Ej0KDGRldmljZVZlcmlmeRgfIAEoCzIZLnhpYW9taS5BdXRoLkRldmljZVZlcmlmeVIMZGV2aW'
        'NlVmVyaWZ5EjcKCmFwcENvbmZpcm0YICABKAsyFy54aWFvbWkuQXV0aC5BcHBDb25maXJtUgph'
        'cHBDb25maXJtEjgKCWF1dGhTdGVwNBghIAEoCzIaLnhpYW9taS5BdXRoLkRldmljZUNvbmZpcm'
        '1SCWF1dGhTdGVwNA==');

@$core.Deprecated('Use companionDeviceDescriptor instead')
const CompanionDevice$json = {
  '1': 'CompanionDevice',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 2, '5': 13, '10': 'unknown1'},
    {'1': 'phoneApiLevel', '3': 2, '4': 2, '5': 2, '10': 'phoneApiLevel'},
    {'1': 'phoneName', '3': 3, '4': 2, '5': 9, '10': 'phoneName'},
    {'1': 'unknown3', '3': 4, '4': 2, '5': 13, '10': 'unknown3'},
    {'1': 'region', '3': 5, '4': 2, '5': 9, '10': 'region'},
  ],
};

/// Descriptor for `CompanionDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List companionDeviceDescriptor =
    $convert.base64Decode('Cg9Db21wYW5pb25EZXZpY2USGgoIdW5rbm93bjEYASACKA1SCHVua25vd24xEiQKDXBob25lQX'
        'BpTGV2ZWwYAiACKAJSDXBob25lQXBpTGV2ZWwSHAoJcGhvbmVOYW1lGAMgAigJUglwaG9uZU5h'
        'bWUSGgoIdW5rbm93bjMYBCACKA1SCHVua25vd24zEhYKBnJlZ2lvbhgFIAIoCVIGcmVnaW9u');

@$core.Deprecated('Use authDescriptor instead')
const Auth$json = {
  '1': 'Auth',
  '3': [Auth_AppVerify$json, Auth_DeviceVerify$json, Auth_AppConfirm$json, Auth_DeviceConfirm$json],
};

@$core.Deprecated('Use authDescriptor instead')
const Auth_AppVerify$json = {
  '1': 'AppVerify',
  '2': [
    {'1': 'nonce', '3': 1, '4': 2, '5': 12, '10': 'nonce'},
    {'1': 'deviceId', '3': 2, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'check_dynamic_code', '3': 3, '4': 1, '5': 8, '10': 'checkDynamicCode'},
  ],
};

@$core.Deprecated('Use authDescriptor instead')
const Auth_DeviceVerify$json = {
  '1': 'DeviceVerify',
  '2': [
    {'1': 'nonce', '3': 1, '4': 2, '5': 12, '10': 'nonce'},
    {'1': 'hmac', '3': 2, '4': 2, '5': 12, '10': 'hmac'},
  ],
};

@$core.Deprecated('Use authDescriptor instead')
const Auth_AppConfirm$json = {
  '1': 'AppConfirm',
  '2': [
    {'1': 'encryptedNonces', '3': 1, '4': 2, '5': 12, '10': 'encryptedNonces'},
    {'1': 'encryptedDeviceInfo', '3': 2, '4': 2, '5': 12, '10': 'encryptedDeviceInfo'},
  ],
};

@$core.Deprecated('Use authDescriptor instead')
const Auth_DeviceConfirm$json = {
  '1': 'DeviceConfirm',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 2, '5': 8, '10': 'unknown1'},
    {'1': 'device_capability', '3': 2, '4': 1, '5': 13, '10': 'deviceCapability'},
    {'1': 'device_capability_2', '3': 3, '4': 1, '5': 13, '10': 'deviceCapability2'},
  ],
};

/// Descriptor for `Auth`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authDescriptor =
    $convert.base64Decode('CgRBdXRoGmsKCUFwcFZlcmlmeRIUCgVub25jZRgBIAIoDFIFbm9uY2USGgoIZGV2aWNlSWQYAi'
        'ABKAlSCGRldmljZUlkEiwKEmNoZWNrX2R5bmFtaWNfY29kZRgDIAEoCFIQY2hlY2tEeW5hbWlj'
        'Q29kZRo4CgxEZXZpY2VWZXJpZnkSFAoFbm9uY2UYASACKAxSBW5vbmNlEhIKBGhtYWMYAiACKA'
        'xSBGhtYWMaaAoKQXBwQ29uZmlybRIoCg9lbmNyeXB0ZWROb25jZXMYASACKAxSD2VuY3J5cHRl'
        'ZE5vbmNlcxIwChNlbmNyeXB0ZWREZXZpY2VJbmZvGAIgAigMUhNlbmNyeXB0ZWREZXZpY2VJbm'
        'ZvGogBCg1EZXZpY2VDb25maXJtEhoKCHVua25vd24xGAEgAigIUgh1bmtub3duMRIrChFkZXZp'
        'Y2VfY2FwYWJpbGl0eRgCIAEoDVIQZGV2aWNlQ2FwYWJpbGl0eRIuChNkZXZpY2VfY2FwYWJpbG'
        'l0eV8yGAMgASgNUhFkZXZpY2VDYXBhYmlsaXR5Mg==');
