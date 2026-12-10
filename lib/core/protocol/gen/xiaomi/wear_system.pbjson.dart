// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_system.proto.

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

@$core.Deprecated('Use vibrationTypeDescriptor instead')
const VibrationType$json = {
  '1': 'VibrationType',
  '2': [
    {'1': 'VIBRATION_TYPE_NONE', '2': 0},
    {'1': 'VIBRATION_TYPE_CALL', '2': 1},
    {'1': 'VIBRATION_TYPE_TASK', '2': 2},
    {'1': 'VIBRATION_TYPE_ALARM', '2': 3},
    {'1': 'VIBRATION_TYPE_NOTIFICATION', '2': 4},
    {'1': 'VIBRATION_TYPE_STANDING', '2': 5},
    {'1': 'VIBRATION_TYPE_SMS', '2': 6},
    {'1': 'VIBRATION_TYPE_GOAL', '2': 7},
    {'1': 'VIBRATION_TYPE_EVENT', '2': 8},
  ],
};

/// Descriptor for `VibrationType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List vibrationTypeDescriptor =
    $convert.base64Decode('Cg1WaWJyYXRpb25UeXBlEhcKE1ZJQlJBVElPTl9UWVBFX05PTkUQABIXChNWSUJSQVRJT05fVF'
        'lQRV9DQUxMEAESFwoTVklCUkFUSU9OX1RZUEVfVEFTSxACEhgKFFZJQlJBVElPTl9UWVBFX0FM'
        'QVJNEAMSHwobVklCUkFUSU9OX1RZUEVfTk9USUZJQ0FUSU9OEAQSGwoXVklCUkFUSU9OX1RZUE'
        'VfU1RBTkRJTkcQBRIWChJWSUJSQVRJT05fVFlQRV9TTVMQBhIXChNWSUJSQVRJT05fVFlQRV9H'
        'T0FMEAcSGAoUVklCUkFUSU9OX1RZUEVfRVZFTlQQCA==');

@$core.Deprecated('Use systemDescriptor instead')
const System$json = {
  '1': 'System',
  '2': [
    {'1': 'power', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.Power', '10': 'power'},
    {'1': 'deviceInfo', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.DeviceInfo', '10': 'deviceInfo'},
    {'1': 'clock', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.Clock', '10': 'clock'},
    {'1': 'findDevice', '3': 5, '4': 1, '5': 13, '10': 'findDevice'},
    {'1': 'raiseToWake', '3': 7, '4': 1, '5': 11, '6': '.xiaomi.RaiseToWake', '10': 'raiseToWake'},
    {'1': 'simpleWidgets', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.SimpleWidgets', '10': 'simpleWidgets'},
    {'1': 'displayItems', '3': 10, '4': 1, '5': 11, '6': '.xiaomi.DisplayItems', '10': 'displayItems'},
    {'1': 'dndStatus', '3': 11, '4': 1, '5': 11, '6': '.xiaomi.DoNotDisturb', '10': 'dndStatus'},
    {'1': 'workoutTypes', '3': 14, '4': 1, '5': 11, '6': '.xiaomi.WorkoutTypes', '10': 'workoutTypes'},
    {
      '1': 'firmwareInstallRequest',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.FirmwareInstallRequest',
      '10': 'firmwareInstallRequest'
    },
    {
      '1': 'firmwareInstallResponse',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.FirmwareInstallResponse',
      '10': 'firmwareInstallResponse'
    },
    {'1': 'password', '3': 19, '4': 1, '5': 11, '6': '.xiaomi.Password', '10': 'password'},
    {'1': 'camera', '3': 15, '4': 1, '5': 11, '6': '.xiaomi.Camera', '10': 'camera'},
    {'1': 'language', '3': 20, '4': 1, '5': 11, '6': '.xiaomi.Language', '10': 'language'},
    {'1': 'widgetScreens', '3': 28, '4': 1, '5': 11, '6': '.xiaomi.WidgetScreens', '10': 'widgetScreens'},
    {'1': 'widgetParts', '3': 29, '4': 1, '5': 11, '6': '.xiaomi.WidgetParts', '10': 'widgetParts'},
    {'1': 'miscSettingGet', '3': 34, '4': 1, '5': 11, '6': '.xiaomi.MiscSettingGet', '10': 'miscSettingGet'},
    {'1': 'miscSettingSet', '3': 35, '4': 1, '5': 11, '6': '.xiaomi.MiscSettingSet', '10': 'miscSettingSet'},
    {
      '1': 'phoneSilentModeGet',
      '3': 36,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.PhoneSilentModeGet',
      '10': 'phoneSilentModeGet'
    },
    {
      '1': 'phoneSilentModeSet',
      '3': 37,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.PhoneSilentModeSet',
      '10': 'phoneSilentModeSet'
    },
    {'1': 'vibrationPatterns', '3': 38, '4': 1, '5': 11, '6': '.xiaomi.VibrationPatterns', '10': 'vibrationPatterns'},
    {
      '1': 'vibrationSetPreset',
      '3': 39,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.VibrationNotificationType',
      '10': 'vibrationSetPreset'
    },
    {
      '1': 'vibrationPatternCreate',
      '3': 40,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.CustomVibrationPattern',
      '10': 'vibrationPatternCreate'
    },
    {'1': 'vibrationTestCustom', '3': 41, '4': 1, '5': 11, '6': '.xiaomi.VibrationTest', '10': 'vibrationTestCustom'},
    {'1': 'vibrationRemove', '3': 42, '4': 1, '5': 11, '6': '.xiaomi.VibrationRemove', '10': 'vibrationRemove'},
    {
      '1': 'vibrationPatternAck',
      '3': 43,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.VibrationPatternAck',
      '10': 'vibrationPatternAck'
    },
    {'1': 'basicDeviceState', '3': 48, '4': 1, '5': 11, '6': '.xiaomi.BasicDeviceState', '10': 'basicDeviceState'},
    {'1': 'deviceState', '3': 49, '4': 1, '5': 11, '6': '.xiaomi.DeviceState', '10': 'deviceState'},
  ],
};

/// Descriptor for `System`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List systemDescriptor =
    $convert.base64Decode('CgZTeXN0ZW0SIwoFcG93ZXIYAiABKAsyDS54aWFvbWkuUG93ZXJSBXBvd2VyEjIKCmRldmljZU'
        'luZm8YAyABKAsyEi54aWFvbWkuRGV2aWNlSW5mb1IKZGV2aWNlSW5mbxIjCgVjbG9jaxgEIAEo'
        'CzINLnhpYW9taS5DbG9ja1IFY2xvY2sSHgoKZmluZERldmljZRgFIAEoDVIKZmluZERldmljZR'
        'I1CgtyYWlzZVRvV2FrZRgHIAEoCzITLnhpYW9taS5SYWlzZVRvV2FrZVILcmFpc2VUb1dha2US'
        'OwoNc2ltcGxlV2lkZ2V0cxgJIAEoCzIVLnhpYW9taS5TaW1wbGVXaWRnZXRzUg1zaW1wbGVXaW'
        'RnZXRzEjgKDGRpc3BsYXlJdGVtcxgKIAEoCzIULnhpYW9taS5EaXNwbGF5SXRlbXNSDGRpc3Bs'
        'YXlJdGVtcxIyCglkbmRTdGF0dXMYCyABKAsyFC54aWFvbWkuRG9Ob3REaXN0dXJiUglkbmRTdG'
        'F0dXMSOAoMd29ya291dFR5cGVzGA4gASgLMhQueGlhb21pLldvcmtvdXRUeXBlc1IMd29ya291'
        'dFR5cGVzElYKFmZpcm13YXJlSW5zdGFsbFJlcXVlc3QYECABKAsyHi54aWFvbWkuRmlybXdhcm'
        'VJbnN0YWxsUmVxdWVzdFIWZmlybXdhcmVJbnN0YWxsUmVxdWVzdBJZChdmaXJtd2FyZUluc3Rh'
        'bGxSZXNwb25zZRgRIAEoCzIfLnhpYW9taS5GaXJtd2FyZUluc3RhbGxSZXNwb25zZVIXZmlybX'
        'dhcmVJbnN0YWxsUmVzcG9uc2USLAoIcGFzc3dvcmQYEyABKAsyEC54aWFvbWkuUGFzc3dvcmRS'
        'CHBhc3N3b3JkEiYKBmNhbWVyYRgPIAEoCzIOLnhpYW9taS5DYW1lcmFSBmNhbWVyYRIsCghsYW'
        '5ndWFnZRgUIAEoCzIQLnhpYW9taS5MYW5ndWFnZVIIbGFuZ3VhZ2USOwoNd2lkZ2V0U2NyZWVu'
        'cxgcIAEoCzIVLnhpYW9taS5XaWRnZXRTY3JlZW5zUg13aWRnZXRTY3JlZW5zEjUKC3dpZGdldF'
        'BhcnRzGB0gASgLMhMueGlhb21pLldpZGdldFBhcnRzUgt3aWRnZXRQYXJ0cxI+Cg5taXNjU2V0'
        'dGluZ0dldBgiIAEoCzIWLnhpYW9taS5NaXNjU2V0dGluZ0dldFIObWlzY1NldHRpbmdHZXQSPg'
        'oObWlzY1NldHRpbmdTZXQYIyABKAsyFi54aWFvbWkuTWlzY1NldHRpbmdTZXRSDm1pc2NTZXR0'
        'aW5nU2V0EkoKEnBob25lU2lsZW50TW9kZUdldBgkIAEoCzIaLnhpYW9taS5QaG9uZVNpbGVudE'
        '1vZGVHZXRSEnBob25lU2lsZW50TW9kZUdldBJKChJwaG9uZVNpbGVudE1vZGVTZXQYJSABKAsy'
        'Gi54aWFvbWkuUGhvbmVTaWxlbnRNb2RlU2V0UhJwaG9uZVNpbGVudE1vZGVTZXQSRwoRdmlicm'
        'F0aW9uUGF0dGVybnMYJiABKAsyGS54aWFvbWkuVmlicmF0aW9uUGF0dGVybnNSEXZpYnJhdGlv'
        'blBhdHRlcm5zElEKEnZpYnJhdGlvblNldFByZXNldBgnIAEoCzIhLnhpYW9taS5WaWJyYXRpb2'
        '5Ob3RpZmljYXRpb25UeXBlUhJ2aWJyYXRpb25TZXRQcmVzZXQSVgoWdmlicmF0aW9uUGF0dGVy'
        'bkNyZWF0ZRgoIAEoCzIeLnhpYW9taS5DdXN0b21WaWJyYXRpb25QYXR0ZXJuUhZ2aWJyYXRpb2'
        '5QYXR0ZXJuQ3JlYXRlEkcKE3ZpYnJhdGlvblRlc3RDdXN0b20YKSABKAsyFS54aWFvbWkuVmli'
        'cmF0aW9uVGVzdFITdmlicmF0aW9uVGVzdEN1c3RvbRJBCg92aWJyYXRpb25SZW1vdmUYKiABKA'
        'syFy54aWFvbWkuVmlicmF0aW9uUmVtb3ZlUg92aWJyYXRpb25SZW1vdmUSTQoTdmlicmF0aW9u'
        'UGF0dGVybkFjaxgrIAEoCzIbLnhpYW9taS5WaWJyYXRpb25QYXR0ZXJuQWNrUhN2aWJyYXRpb2'
        '5QYXR0ZXJuQWNrEkQKEGJhc2ljRGV2aWNlU3RhdGUYMCABKAsyGC54aWFvbWkuQmFzaWNEZXZp'
        'Y2VTdGF0ZVIQYmFzaWNEZXZpY2VTdGF0ZRI1CgtkZXZpY2VTdGF0ZRgxIAEoCzITLnhpYW9taS'
        '5EZXZpY2VTdGF0ZVILZGV2aWNlU3RhdGU=');

@$core.Deprecated('Use powerDescriptor instead')
const Power$json = {
  '1': 'Power',
  '2': [
    {'1': 'battery', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.Battery', '10': 'battery'},
  ],
};

/// Descriptor for `Power`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List powerDescriptor =
    $convert.base64Decode('CgVQb3dlchIpCgdiYXR0ZXJ5GAEgASgLMg8ueGlhb21pLkJhdHRlcnlSB2JhdHRlcnk=');

@$core.Deprecated('Use batteryDescriptor instead')
const Battery$json = {
  '1': 'Battery',
  '2': [
    {'1': 'level', '3': 1, '4': 1, '5': 13, '10': 'level'},
    {'1': 'state', '3': 2, '4': 1, '5': 13, '10': 'state'},
    {'1': 'lastCharge', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.LastCharge', '10': 'lastCharge'},
  ],
};

/// Descriptor for `Battery`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batteryDescriptor =
    $convert.base64Decode('CgdCYXR0ZXJ5EhQKBWxldmVsGAEgASgNUgVsZXZlbBIUCgVzdGF0ZRgCIAEoDVIFc3RhdGUSMg'
        'oKbGFzdENoYXJnZRgDIAEoCzISLnhpYW9taS5MYXN0Q2hhcmdlUgpsYXN0Q2hhcmdl');

@$core.Deprecated('Use lastChargeDescriptor instead')
const LastCharge$json = {
  '1': 'LastCharge',
  '2': [
    {'1': 'state', '3': 1, '4': 1, '5': 13, '10': 'state'},
    {'1': 'timestampSeconds', '3': 2, '4': 1, '5': 13, '10': 'timestampSeconds'},
  ],
};

/// Descriptor for `LastCharge`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lastChargeDescriptor =
    $convert.base64Decode('CgpMYXN0Q2hhcmdlEhQKBXN0YXRlGAEgASgNUgVzdGF0ZRIqChB0aW1lc3RhbXBTZWNvbmRzGA'
        'IgASgNUhB0aW1lc3RhbXBTZWNvbmRz');

@$core.Deprecated('Use deviceInfoDescriptor instead')
const DeviceInfo$json = {
  '1': 'DeviceInfo',
  '2': [
    {'1': 'serialNumber', '3': 1, '4': 2, '5': 9, '10': 'serialNumber'},
    {'1': 'firmware', '3': 2, '4': 2, '5': 9, '10': 'firmware'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 9, '10': 'unknown3'},
    {'1': 'model', '3': 4, '4': 2, '5': 9, '10': 'model'},
  ],
};

/// Descriptor for `DeviceInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceInfoDescriptor =
    $convert.base64Decode('CgpEZXZpY2VJbmZvEiIKDHNlcmlhbE51bWJlchgBIAIoCVIMc2VyaWFsTnVtYmVyEhoKCGZpcm'
        '13YXJlGAIgAigJUghmaXJtd2FyZRIaCgh1bmtub3duMxgDIAEoCVIIdW5rbm93bjMSFAoFbW9k'
        'ZWwYBCACKAlSBW1vZGVs');

@$core.Deprecated('Use clockDescriptor instead')
const Clock$json = {
  '1': 'Clock',
  '2': [
    {'1': 'date', '3': 1, '4': 2, '5': 11, '6': '.xiaomi.Date', '10': 'date'},
    {'1': 'time', '3': 2, '4': 2, '5': 11, '6': '.xiaomi.Time', '10': 'time'},
    {'1': 'timezone', '3': 3, '4': 2, '5': 11, '6': '.xiaomi.TimeZone', '10': 'timezone'},
    {'1': 'isNot24hour', '3': 4, '4': 1, '5': 8, '10': 'isNot24hour'},
  ],
};

/// Descriptor for `Clock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clockDescriptor =
    $convert.base64Decode('CgVDbG9jaxIgCgRkYXRlGAEgAigLMgwueGlhb21pLkRhdGVSBGRhdGUSIAoEdGltZRgCIAIoCz'
        'IMLnhpYW9taS5UaW1lUgR0aW1lEiwKCHRpbWV6b25lGAMgAigLMhAueGlhb21pLlRpbWVab25l'
        'Ugh0aW1lem9uZRIgCgtpc05vdDI0aG91chgEIAEoCFILaXNOb3QyNGhvdXI=');

@$core.Deprecated('Use raiseToWakeDescriptor instead')
const RaiseToWake$json = {
  '1': 'RaiseToWake',
  '2': [
    {'1': 'mode', '3': 1, '4': 1, '5': 13, '10': 'mode'},
    {'1': 'start', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'start'},
    {'1': 'end', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.HourMinute', '10': 'end'},
  ],
};

/// Descriptor for `RaiseToWake`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List raiseToWakeDescriptor =
    $convert.base64Decode('CgtSYWlzZVRvV2FrZRISCgRtb2RlGAEgASgNUgRtb2RlEigKBXN0YXJ0GAIgASgLMhIueGlhb2'
        '1pLkhvdXJNaW51dGVSBXN0YXJ0EiQKA2VuZBgDIAEoCzISLnhpYW9taS5Ib3VyTWludXRlUgNl'
        'bmQ=');

@$core.Deprecated('Use simpleWidgetsDescriptor instead')
const SimpleWidgets$json = {
  '1': 'SimpleWidgets',
  '2': [
    {'1': 'simpleWidget', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.SimpleWidget', '10': 'simpleWidget'},
    {'1': 'unk2', '3': 2, '4': 1, '5': 13, '10': 'unk2'},
    {'1': 'unk3', '3': 3, '4': 1, '5': 13, '10': 'unk3'},
  ],
};

/// Descriptor for `SimpleWidgets`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List simpleWidgetsDescriptor =
    $convert.base64Decode('Cg1TaW1wbGVXaWRnZXRzEjgKDHNpbXBsZVdpZGdldBgBIAMoCzIULnhpYW9taS5TaW1wbGVXaW'
        'RnZXRSDHNpbXBsZVdpZGdldBISCgR1bmsyGAIgASgNUgR1bmsyEhIKBHVuazMYAyABKA1SBHVu'
        'azM=');

@$core.Deprecated('Use simpleWidgetDescriptor instead')
const SimpleWidget$json = {
  '1': 'SimpleWidget',
  '2': [
    {'1': 'unk1', '3': 1, '4': 1, '5': 13, '10': 'unk1'},
    {'1': 'enabled', '3': 2, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'unk3', '3': 3, '4': 1, '5': 13, '10': 'unk3'},
  ],
};

/// Descriptor for `SimpleWidget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List simpleWidgetDescriptor =
    $convert.base64Decode('CgxTaW1wbGVXaWRnZXQSEgoEdW5rMRgBIAEoDVIEdW5rMRIYCgdlbmFibGVkGAIgASgIUgdlbm'
        'FibGVkEhIKBHVuazMYAyABKA1SBHVuazM=');

@$core.Deprecated('Use displayItemsDescriptor instead')
const DisplayItems$json = {
  '1': 'DisplayItems',
  '2': [
    {'1': 'displayItem', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.DisplayItem', '10': 'displayItem'},
  ],
};

/// Descriptor for `DisplayItems`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List displayItemsDescriptor =
    $convert.base64Decode('CgxEaXNwbGF5SXRlbXMSNQoLZGlzcGxheUl0ZW0YASADKAsyEy54aWFvbWkuRGlzcGxheUl0ZW'
        '1SC2Rpc3BsYXlJdGVt');

@$core.Deprecated('Use displayItemDescriptor instead')
const DisplayItem$json = {
  '1': 'DisplayItem',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'disabled', '3': 3, '4': 1, '5': 8, '10': 'disabled'},
    {'1': 'isSettings', '3': 4, '4': 1, '5': 13, '10': 'isSettings'},
    {'1': 'unknown5', '3': 5, '4': 1, '5': 13, '10': 'unknown5'},
    {'1': 'inMoreSection', '3': 6, '4': 1, '5': 8, '10': 'inMoreSection'},
  ],
};

/// Descriptor for `DisplayItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List displayItemDescriptor =
    $convert.base64Decode('CgtEaXNwbGF5SXRlbRISCgRjb2RlGAEgASgJUgRjb2RlEhIKBG5hbWUYAiABKAlSBG5hbWUSGg'
        'oIZGlzYWJsZWQYAyABKAhSCGRpc2FibGVkEh4KCmlzU2V0dGluZ3MYBCABKA1SCmlzU2V0dGlu'
        'Z3MSGgoIdW5rbm93bjUYBSABKA1SCHVua25vd241EiQKDWluTW9yZVNlY3Rpb24YBiABKAhSDW'
        'luTW9yZVNlY3Rpb24=');

@$core.Deprecated('Use cameraDescriptor instead')
const Camera$json = {
  '1': 'Camera',
  '2': [
    {'1': 'enabled', '3': 1, '4': 2, '5': 8, '10': 'enabled'},
  ],
};

/// Descriptor for `Camera`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cameraDescriptor =
    $convert.base64Decode('CgZDYW1lcmESGAoHZW5hYmxlZBgBIAIoCFIHZW5hYmxlZA==');

@$core.Deprecated('Use languageDescriptor instead')
const Language$json = {
  '1': 'Language',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `Language`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List languageDescriptor = $convert.base64Decode('CghMYW5ndWFnZRISCgRjb2RlGAEgASgJUgRjb2Rl');

@$core.Deprecated('Use workoutTypesDescriptor instead')
const WorkoutTypes$json = {
  '1': 'WorkoutTypes',
  '2': [
    {'1': 'workoutType', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WorkoutType', '10': 'workoutType'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `WorkoutTypes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutTypesDescriptor =
    $convert.base64Decode('CgxXb3Jrb3V0VHlwZXMSNQoLd29ya291dFR5cGUYASADKAsyEy54aWFvbWkuV29ya291dFR5cG'
        'VSC3dvcmtvdXRUeXBlEhoKCHVua25vd24yGAIgASgNUgh1bmtub3duMg==');

@$core.Deprecated('Use workoutTypeDescriptor instead')
const WorkoutType$json = {
  '1': 'WorkoutType',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 13, '10': 'type'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
  ],
};

/// Descriptor for `WorkoutType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workoutTypeDescriptor =
    $convert.base64Decode('CgtXb3Jrb3V0VHlwZRISCgR0eXBlGAEgASgNUgR0eXBlEhoKCHVua25vd24yGAIgASgNUgh1bm'
        'tub3duMg==');

@$core.Deprecated('Use widgetScreensDescriptor instead')
const WidgetScreens$json = {
  '1': 'WidgetScreens',
  '2': [
    {'1': 'widgetScreen', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WidgetScreen', '10': 'widgetScreen'},
    {'1': 'isFullList', '3': 2, '4': 1, '5': 13, '10': 'isFullList'},
    {
      '1': 'widgetsCapabilities',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.WidgetsCapabilities',
      '10': 'widgetsCapabilities'
    },
  ],
};

/// Descriptor for `WidgetScreens`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetScreensDescriptor =
    $convert.base64Decode('Cg1XaWRnZXRTY3JlZW5zEjgKDHdpZGdldFNjcmVlbhgBIAMoCzIULnhpYW9taS5XaWRnZXRTY3'
        'JlZW5SDHdpZGdldFNjcmVlbhIeCgppc0Z1bGxMaXN0GAIgASgNUgppc0Z1bGxMaXN0Ek0KE3dp'
        'ZGdldHNDYXBhYmlsaXRpZXMYAyABKAsyGy54aWFvbWkuV2lkZ2V0c0NhcGFiaWxpdGllc1ITd2'
        'lkZ2V0c0NhcGFiaWxpdGllcw==');

@$core.Deprecated('Use widgetsCapabilitiesDescriptor instead')
const WidgetsCapabilities$json = {
  '1': 'WidgetsCapabilities',
  '2': [
    {'1': 'minWidgets', '3': 1, '4': 1, '5': 13, '10': 'minWidgets'},
    {'1': 'maxWidgets', '3': 2, '4': 1, '5': 13, '10': 'maxWidgets'},
    {'1': 'supportedLayoutStyles', '3': 3, '4': 1, '5': 13, '10': 'supportedLayoutStyles'},
  ],
};

/// Descriptor for `WidgetsCapabilities`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetsCapabilitiesDescriptor =
    $convert.base64Decode('ChNXaWRnZXRzQ2FwYWJpbGl0aWVzEh4KCm1pbldpZGdldHMYASABKA1SCm1pbldpZGdldHMSHg'
        'oKbWF4V2lkZ2V0cxgCIAEoDVIKbWF4V2lkZ2V0cxI0ChVzdXBwb3J0ZWRMYXlvdXRTdHlsZXMY'
        'AyABKA1SFXN1cHBvcnRlZExheW91dFN0eWxlcw==');

@$core.Deprecated('Use widgetScreenDescriptor instead')
const WidgetScreen$json = {
  '1': 'WidgetScreen',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'layout', '3': 2, '4': 1, '5': 13, '10': 'layout'},
    {'1': 'widgetPart', '3': 3, '4': 3, '5': 11, '6': '.xiaomi.WidgetPart', '10': 'widgetPart'},
  ],
};

/// Descriptor for `WidgetScreen`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetScreenDescriptor =
    $convert.base64Decode('CgxXaWRnZXRTY3JlZW4SDgoCaWQYASABKA1SAmlkEhYKBmxheW91dBgCIAEoDVIGbGF5b3V0Ej'
        'IKCndpZGdldFBhcnQYAyADKAsyEi54aWFvbWkuV2lkZ2V0UGFydFIKd2lkZ2V0UGFydA==');

@$core.Deprecated('Use widgetPartsDescriptor instead')
const WidgetParts$json = {
  '1': 'WidgetParts',
  '2': [
    {'1': 'widgetPart', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WidgetPart', '10': 'widgetPart'},
  ],
};

/// Descriptor for `WidgetParts`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetPartsDescriptor =
    $convert.base64Decode('CgtXaWRnZXRQYXJ0cxIyCgp3aWRnZXRQYXJ0GAEgAygLMhIueGlhb21pLldpZGdldFBhcnRSCn'
        'dpZGdldFBhcnQ=');

@$core.Deprecated('Use widgetPartDescriptor instead')
const WidgetPart$json = {
  '1': 'WidgetPart',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 13, '10': 'type'},
    {'1': 'function', '3': 2, '4': 1, '5': 13, '10': 'function'},
    {'1': 'id', '3': 3, '4': 1, '5': 13, '10': 'id'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subType', '3': 5, '4': 1, '5': 13, '10': 'subType'},
    {'1': 'appId', '3': 6, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'unknown7', '3': 7, '4': 1, '5': 9, '10': 'unknown7'},
  ],
};

/// Descriptor for `WidgetPart`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetPartDescriptor =
    $convert.base64Decode('CgpXaWRnZXRQYXJ0EhIKBHR5cGUYASABKA1SBHR5cGUSGgoIZnVuY3Rpb24YAiABKA1SCGZ1bm'
        'N0aW9uEg4KAmlkGAMgASgNUgJpZBIUCgV0aXRsZRgEIAEoCVIFdGl0bGUSGAoHc3ViVHlwZRgF'
        'IAEoDVIHc3ViVHlwZRIUCgVhcHBJZBgGIAEoCVIFYXBwSWQSGgoIdW5rbm93bjcYByABKAlSCH'
        'Vua25vd243');

@$core.Deprecated('Use doNotDisturbDescriptor instead')
const DoNotDisturb$json = {
  '1': 'DoNotDisturb',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 13, '10': 'status'},
  ],
};

/// Descriptor for `DoNotDisturb`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List doNotDisturbDescriptor =
    $convert.base64Decode('CgxEb05vdERpc3R1cmISFgoGc3RhdHVzGAEgASgNUgZzdGF0dXM=');

@$core.Deprecated('Use miscSettingGetDescriptor instead')
const MiscSettingGet$json = {
  '1': 'MiscSettingGet',
  '2': [
    {'1': 'setting', '3': 1, '4': 1, '5': 13, '10': 'setting'},
  ],
};

/// Descriptor for `MiscSettingGet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List miscSettingGetDescriptor =
    $convert.base64Decode('Cg5NaXNjU2V0dGluZ0dldBIYCgdzZXR0aW5nGAEgASgNUgdzZXR0aW5n');

@$core.Deprecated('Use miscSettingSetDescriptor instead')
const MiscSettingSet$json = {
  '1': 'MiscSettingSet',
  '2': [
    {
      '1': 'miscNotificationSettings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.MiscNotificationSettings',
      '10': 'miscNotificationSettings'
    },
    {'1': 'dndSync', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.DndSync', '10': 'dndSync'},
    {'1': 'wearingMode', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.WearingMode', '10': 'wearingMode'},
  ],
};

/// Descriptor for `MiscSettingSet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List miscSettingSetDescriptor =
    $convert.base64Decode('Cg5NaXNjU2V0dGluZ1NldBJcChhtaXNjTm90aWZpY2F0aW9uU2V0dGluZ3MYASABKAsyIC54aW'
        'FvbWkuTWlzY05vdGlmaWNhdGlvblNldHRpbmdzUhhtaXNjTm90aWZpY2F0aW9uU2V0dGluZ3MS'
        'KQoHZG5kU3luYxgCIAEoCzIPLnhpYW9taS5EbmRTeW5jUgdkbmRTeW5jEjUKC3dlYXJpbmdNb2'
        'RlGAMgASgLMhMueGlhb21pLldlYXJpbmdNb2RlUgt3ZWFyaW5nTW9kZQ==');

@$core.Deprecated('Use miscNotificationSettingsDescriptor instead')
const MiscNotificationSettings$json = {
  '1': 'MiscNotificationSettings',
  '2': [
    {'1': 'wakeScreen', '3': 1, '4': 1, '5': 13, '10': 'wakeScreen'},
    {'1': 'onlyWhenPhoneLocked', '3': 2, '4': 1, '5': 13, '10': 'onlyWhenPhoneLocked'},
    {'1': 'onlyWhenWorn', '3': 3, '4': 1, '5': 13, '10': 'onlyWhenWorn'},
  ],
};

/// Descriptor for `MiscNotificationSettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List miscNotificationSettingsDescriptor =
    $convert.base64Decode('ChhNaXNjTm90aWZpY2F0aW9uU2V0dGluZ3MSHgoKd2FrZVNjcmVlbhgBIAEoDVIKd2FrZVNjcm'
        'VlbhIwChNvbmx5V2hlblBob25lTG9ja2VkGAIgASgNUhNvbmx5V2hlblBob25lTG9ja2VkEiIK'
        'DG9ubHlXaGVuV29ybhgDIAEoDVIMb25seVdoZW5Xb3Ju');

@$core.Deprecated('Use dndSyncDescriptor instead')
const DndSync$json = {
  '1': 'DndSync',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 13, '10': 'enabled'},
  ],
};

/// Descriptor for `DndSync`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dndSyncDescriptor =
    $convert.base64Decode('CgdEbmRTeW5jEhgKB2VuYWJsZWQYASABKA1SB2VuYWJsZWQ=');

@$core.Deprecated('Use wearingModeDescriptor instead')
const WearingMode$json = {
  '1': 'WearingMode',
  '2': [
    {'1': 'mode', '3': 1, '4': 1, '5': 13, '10': 'mode'},
  ],
};

/// Descriptor for `WearingMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wearingModeDescriptor =
    $convert.base64Decode('CgtXZWFyaW5nTW9kZRISCgRtb2RlGAEgASgNUgRtb2Rl');

@$core.Deprecated('Use firmwareInstallRequestDescriptor instead')
const FirmwareInstallRequest$json = {
  '1': 'FirmwareInstallRequest',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 1, '5': 13, '10': 'unknown1'},
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
    {'1': 'md5', '3': 4, '4': 1, '5': 9, '10': 'md5'},
  ],
};

/// Descriptor for `FirmwareInstallRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareInstallRequestDescriptor =
    $convert.base64Decode('ChZGaXJtd2FyZUluc3RhbGxSZXF1ZXN0EhoKCHVua25vd24xGAEgASgNUgh1bmtub3duMRIaCg'
        'h1bmtub3duMhgCIAEoDVIIdW5rbm93bjISGAoHdmVyc2lvbhgDIAEoCVIHdmVyc2lvbhIQCgNt'
        'ZDUYBCABKAlSA21kNQ==');

@$core.Deprecated('Use firmwareInstallResponseDescriptor instead')
const FirmwareInstallResponse$json = {
  '1': 'FirmwareInstallResponse',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 13, '10': 'status'},
  ],
};

/// Descriptor for `FirmwareInstallResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List firmwareInstallResponseDescriptor =
    $convert.base64Decode('ChdGaXJtd2FyZUluc3RhbGxSZXNwb25zZRIWCgZzdGF0dXMYASABKA1SBnN0YXR1cw==');

@$core.Deprecated('Use passwordDescriptor instead')
const Password$json = {
  '1': 'Password',
  '2': [
    {'1': 'state', '3': 1, '4': 1, '5': 13, '10': 'state'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
  ],
};

/// Descriptor for `Password`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List passwordDescriptor =
    $convert.base64Decode('CghQYXNzd29yZBIUCgVzdGF0ZRgBIAEoDVIFc3RhdGUSGgoIcGFzc3dvcmQYAiABKAlSCHBhc3'
        'N3b3JkEhoKCHVua25vd24zGAMgASgNUgh1bmtub3duMw==');

@$core.Deprecated('Use phoneSilentModeGetDescriptor instead')
const PhoneSilentModeGet$json = {
  '1': 'PhoneSilentModeGet',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 1, '5': 13, '10': 'unknown1'},
  ],
};

/// Descriptor for `PhoneSilentModeGet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List phoneSilentModeGetDescriptor =
    $convert.base64Decode('ChJQaG9uZVNpbGVudE1vZGVHZXQSGgoIdW5rbm93bjEYASABKA1SCHVua25vd24x');

@$core.Deprecated('Use phoneSilentModeSetDescriptor instead')
const PhoneSilentModeSet$json = {
  '1': 'PhoneSilentModeSet',
  '2': [
    {'1': 'phoneSilentMode', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.PhoneSilentMode', '10': 'phoneSilentMode'},
  ],
};

/// Descriptor for `PhoneSilentModeSet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List phoneSilentModeSetDescriptor =
    $convert.base64Decode('ChJQaG9uZVNpbGVudE1vZGVTZXQSQQoPcGhvbmVTaWxlbnRNb2RlGAEgASgLMhcueGlhb21pLl'
        'Bob25lU2lsZW50TW9kZVIPcGhvbmVTaWxlbnRNb2Rl');

@$core.Deprecated('Use phoneSilentModeDescriptor instead')
const PhoneSilentMode$json = {
  '1': 'PhoneSilentMode',
  '2': [
    {'1': 'silent', '3': 1, '4': 1, '5': 8, '10': 'silent'},
  ],
};

/// Descriptor for `PhoneSilentMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List phoneSilentModeDescriptor =
    $convert.base64Decode('Cg9QaG9uZVNpbGVudE1vZGUSFgoGc2lsZW50GAEgASgIUgZzaWxlbnQ=');

@$core.Deprecated('Use vibrationPatternsDescriptor instead')
const VibrationPatterns$json = {
  '1': 'VibrationPatterns',
  '2': [
    {
      '1': 'notificationType',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.xiaomi.VibrationNotificationType',
      '10': 'notificationType'
    },
    {'1': 'unknown2', '3': 2, '4': 1, '5': 13, '10': 'unknown2'},
    {
      '1': 'customVibrationPattern',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.xiaomi.CustomVibrationPattern',
      '10': 'customVibrationPattern'
    },
  ],
};

/// Descriptor for `VibrationPatterns`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationPatternsDescriptor =
    $convert.base64Decode('ChFWaWJyYXRpb25QYXR0ZXJucxJNChBub3RpZmljYXRpb25UeXBlGAEgAygLMiEueGlhb21pLl'
        'ZpYnJhdGlvbk5vdGlmaWNhdGlvblR5cGVSEG5vdGlmaWNhdGlvblR5cGUSGgoIdW5rbm93bjIY'
        'AiABKA1SCHVua25vd24yElYKFmN1c3RvbVZpYnJhdGlvblBhdHRlcm4YAyADKAsyHi54aWFvbW'
        'kuQ3VzdG9tVmlicmF0aW9uUGF0dGVyblIWY3VzdG9tVmlicmF0aW9uUGF0dGVybg==');

@$core.Deprecated('Use customVibrationPatternDescriptor instead')
const CustomVibrationPattern$json = {
  '1': 'CustomVibrationPattern',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'vibration', '3': 3, '4': 3, '5': 11, '6': '.xiaomi.Vibration', '10': 'vibration'},
    {'1': 'type', '3': 4, '4': 1, '5': 13, '10': 'type'},
  ],
};

/// Descriptor for `CustomVibrationPattern`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customVibrationPatternDescriptor =
    $convert.base64Decode('ChZDdXN0b21WaWJyYXRpb25QYXR0ZXJuEg4KAmlkGAEgASgNUgJpZBISCgRuYW1lGAIgASgJUg'
        'RuYW1lEi8KCXZpYnJhdGlvbhgDIAMoCzIRLnhpYW9taS5WaWJyYXRpb25SCXZpYnJhdGlvbhIS'
        'CgR0eXBlGAQgASgNUgR0eXBl');

@$core.Deprecated('Use vibrationNotificationTypeDescriptor instead')
const VibrationNotificationType$json = {
  '1': 'VibrationNotificationType',
  '2': [
    {'1': 'notificationType', '3': 1, '4': 1, '5': 13, '10': 'notificationType'},
    {'1': 'preset', '3': 2, '4': 1, '5': 13, '10': 'preset'},
  ],
};

/// Descriptor for `VibrationNotificationType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationNotificationTypeDescriptor =
    $convert.base64Decode('ChlWaWJyYXRpb25Ob3RpZmljYXRpb25UeXBlEioKEG5vdGlmaWNhdGlvblR5cGUYASABKA1SEG'
        '5vdGlmaWNhdGlvblR5cGUSFgoGcHJlc2V0GAIgASgNUgZwcmVzZXQ=');

@$core.Deprecated('Use vibrationTestDescriptor instead')
const VibrationTest$json = {
  '1': 'VibrationTest',
  '2': [
    {'1': 'vibration', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.Vibration', '10': 'vibration'},
  ],
};

/// Descriptor for `VibrationTest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationTestDescriptor =
    $convert.base64Decode('Cg1WaWJyYXRpb25UZXN0Ei8KCXZpYnJhdGlvbhgBIAMoCzIRLnhpYW9taS5WaWJyYXRpb25SCX'
        'ZpYnJhdGlvbg==');

@$core.Deprecated('Use vibrationPatternAckDescriptor instead')
const VibrationPatternAck$json = {
  '1': 'VibrationPatternAck',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 13, '10': 'status'},
  ],
};

/// Descriptor for `VibrationPatternAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationPatternAckDescriptor =
    $convert.base64Decode('ChNWaWJyYXRpb25QYXR0ZXJuQWNrEhYKBnN0YXR1cxgBIAEoDVIGc3RhdHVz');

@$core.Deprecated('Use vibrationRemoveDescriptor instead')
const VibrationRemove$json = {
  '1': 'VibrationRemove',
  '2': [
    {'1': 'id', '3': 1, '4': 3, '5': 13, '10': 'id'},
  ],
};

/// Descriptor for `VibrationRemove`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationRemoveDescriptor =
    $convert.base64Decode('Cg9WaWJyYXRpb25SZW1vdmUSDgoCaWQYASADKA1SAmlk');

@$core.Deprecated('Use vibrationDescriptor instead')
const Vibration$json = {
  '1': 'Vibration',
  '2': [
    {'1': 'vibrate', '3': 1, '4': 1, '5': 13, '10': 'vibrate'},
    {'1': 'ms', '3': 2, '4': 1, '5': 13, '10': 'ms'},
    {'1': 'strength', '3': 3, '4': 1, '5': 13, '10': 'strength'},
  ],
};

/// Descriptor for `Vibration`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vibrationDescriptor =
    $convert.base64Decode('CglWaWJyYXRpb24SGAoHdmlicmF0ZRgBIAEoDVIHdmlicmF0ZRIOCgJtcxgCIAEoDVICbXMSGg'
        'oIc3RyZW5ndGgYAyABKA1SCHN0cmVuZ3Ro');

@$core.Deprecated('Use deviceActivityStateDescriptor instead')
const DeviceActivityState$json = {
  '1': 'DeviceActivityState',
  '2': [
    {'1': 'activityType', '3': 1, '4': 1, '5': 13, '10': 'activityType'},
    {'1': 'currentActivityState', '3': 2, '4': 1, '5': 13, '10': 'currentActivityState'},
  ],
};

/// Descriptor for `DeviceActivityState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceActivityStateDescriptor =
    $convert.base64Decode('ChNEZXZpY2VBY3Rpdml0eVN0YXRlEiIKDGFjdGl2aXR5VHlwZRgBIAEoDVIMYWN0aXZpdHlUeX'
        'BlEjIKFGN1cnJlbnRBY3Rpdml0eVN0YXRlGAIgASgNUhRjdXJyZW50QWN0aXZpdHlTdGF0ZQ==');

@$core.Deprecated('Use basicDeviceStateDescriptor instead')
const BasicDeviceState$json = {
  '1': 'BasicDeviceState',
  '2': [
    {'1': 'isCharging', '3': 1, '4': 2, '5': 8, '10': 'isCharging'},
    {'1': 'batteryLevel', '3': 2, '4': 1, '5': 13, '10': 'batteryLevel'},
    {'1': 'isWorn', '3': 3, '4': 2, '5': 8, '10': 'isWorn'},
    {'1': 'isUserAsleep', '3': 4, '4': 2, '5': 8, '10': 'isUserAsleep'},
    {'1': 'activityState', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.DeviceActivityState', '10': 'activityState'},
  ],
};

/// Descriptor for `BasicDeviceState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List basicDeviceStateDescriptor =
    $convert.base64Decode('ChBCYXNpY0RldmljZVN0YXRlEh4KCmlzQ2hhcmdpbmcYASACKAhSCmlzQ2hhcmdpbmcSIgoMYm'
        'F0dGVyeUxldmVsGAIgASgNUgxiYXR0ZXJ5TGV2ZWwSFgoGaXNXb3JuGAMgAigIUgZpc1dvcm4S'
        'IgoMaXNVc2VyQXNsZWVwGAQgAigIUgxpc1VzZXJBc2xlZXASQQoNYWN0aXZpdHlTdGF0ZRgFIA'
        'EoCzIbLnhpYW9taS5EZXZpY2VBY3Rpdml0eVN0YXRlUg1hY3Rpdml0eVN0YXRl');

@$core.Deprecated('Use deviceStateDescriptor instead')
const DeviceState$json = {
  '1': 'DeviceState',
  '2': [
    {'1': 'chargingState', '3': 1, '4': 1, '5': 13, '10': 'chargingState'},
    {'1': 'wearingState', '3': 2, '4': 1, '5': 13, '10': 'wearingState'},
    {'1': 'sleepState', '3': 3, '4': 1, '5': 13, '10': 'sleepState'},
    {'1': 'warningState', '3': 4, '4': 1, '5': 13, '10': 'warningState'},
    {'1': 'activityState', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.DeviceActivityState', '10': 'activityState'},
  ],
};

/// Descriptor for `DeviceState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceStateDescriptor =
    $convert.base64Decode('CgtEZXZpY2VTdGF0ZRIkCg1jaGFyZ2luZ1N0YXRlGAEgASgNUg1jaGFyZ2luZ1N0YXRlEiIKDH'
        'dlYXJpbmdTdGF0ZRgCIAEoDVIMd2VhcmluZ1N0YXRlEh4KCnNsZWVwU3RhdGUYAyABKA1SCnNs'
        'ZWVwU3RhdGUSIgoMd2FybmluZ1N0YXRlGAQgASgNUgx3YXJuaW5nU3RhdGUSQQoNYWN0aXZpdH'
        'lTdGF0ZRgFIAEoCzIbLnhpYW9taS5EZXZpY2VBY3Rpdml0eVN0YXRlUg1hY3Rpdml0eVN0YXRl');
