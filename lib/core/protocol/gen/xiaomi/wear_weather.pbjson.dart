// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_weather.proto.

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

@$core.Deprecated('Use weatherDescriptor instead')
const Weather$json = {
  '1': 'Weather',
  '2': [
    {'1': 'current', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.WeatherCurrent', '10': 'current'},
    {'1': 'forecast', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.WeatherForecast', '10': 'forecast'},
    {'1': 'locations', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.WeatherLocations', '10': 'locations'},
    {'1': 'location', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.WeatherLocation', '10': 'location'},
    {'1': 'prefs', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.WeatherPrefs', '10': 'prefs'},
  ],
};

/// Descriptor for `Weather`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherDescriptor =
    $convert.base64Decode('CgdXZWF0aGVyEjAKB2N1cnJlbnQYASABKAsyFi54aWFvbWkuV2VhdGhlckN1cnJlbnRSB2N1cn'
        'JlbnQSMwoIZm9yZWNhc3QYAiABKAsyFy54aWFvbWkuV2VhdGhlckZvcmVjYXN0Ughmb3JlY2Fz'
        'dBI2Cglsb2NhdGlvbnMYBCABKAsyGC54aWFvbWkuV2VhdGhlckxvY2F0aW9uc1IJbG9jYXRpb2'
        '5zEjMKCGxvY2F0aW9uGAUgASgLMhcueGlhb21pLldlYXRoZXJMb2NhdGlvblIIbG9jYXRpb24S'
        'KgoFcHJlZnMYBiABKAsyFC54aWFvbWkuV2VhdGhlclByZWZzUgVwcmVmcw==');

@$core.Deprecated('Use weatherCurrentDescriptor instead')
const WeatherCurrent$json = {
  '1': 'WeatherCurrent',
  '2': [
    {'1': 'metadata', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.WeatherMetadata', '10': 'metadata'},
    {'1': 'weatherCondition', '3': 2, '4': 2, '5': 13, '10': 'weatherCondition'},
    {'1': 'temperature', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'temperature'},
    {'1': 'humidity', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'humidity'},
    {'1': 'wind', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'wind'},
    {'1': 'uv', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'uv'},
    {'1': 'aqi', '3': 7, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'aqi'},
    {'1': 'warning', '3': 8, '4': 1, '5': 11, '6': '.xiaomi.WeatherWarnings', '10': 'warning'},
    {'1': 'pressure', '3': 9, '4': 1, '5': 2, '10': 'pressure'},
  ],
};

/// Descriptor for `WeatherCurrent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherCurrentDescriptor =
    $convert.base64Decode('Cg5XZWF0aGVyQ3VycmVudBIzCghtZXRhZGF0YRgBIAEoCzIXLnhpYW9taS5XZWF0aGVyTWV0YW'
        'RhdGFSCG1ldGFkYXRhEioKEHdlYXRoZXJDb25kaXRpb24YAiACKA1SEHdlYXRoZXJDb25kaXRp'
        'b24SOgoLdGVtcGVyYXR1cmUYAyABKAsyGC54aWFvbWkuV2VhdGhlclVuaXRWYWx1ZVILdGVtcG'
        'VyYXR1cmUSNAoIaHVtaWRpdHkYBCABKAsyGC54aWFvbWkuV2VhdGhlclVuaXRWYWx1ZVIIaHVt'
        'aWRpdHkSLAoEd2luZBgFIAEoCzIYLnhpYW9taS5XZWF0aGVyVW5pdFZhbHVlUgR3aW5kEigKAn'
        'V2GAYgASgLMhgueGlhb21pLldlYXRoZXJVbml0VmFsdWVSAnV2EioKA2FxaRgHIAEoCzIYLnhp'
        'YW9taS5XZWF0aGVyVW5pdFZhbHVlUgNhcWkSMQoHd2FybmluZxgIIAEoCzIXLnhpYW9taS5XZW'
        'F0aGVyV2FybmluZ3NSB3dhcm5pbmcSGgoIcHJlc3N1cmUYCSABKAJSCHByZXNzdXJl');

@$core.Deprecated('Use weatherMetadataDescriptor instead')
const WeatherMetadata$json = {
  '1': 'WeatherMetadata',
  '2': [
    {'1': 'publicationTimestamp', '3': 1, '4': 2, '5': 9, '10': 'publicationTimestamp'},
    {'1': 'cityName', '3': 2, '4': 2, '5': 9, '10': 'cityName'},
    {'1': 'locationName', '3': 3, '4': 2, '5': 9, '10': 'locationName'},
    {'1': 'locationKey', '3': 4, '4': 1, '5': 9, '10': 'locationKey'},
    {'1': 'isCurrentLocation', '3': 5, '4': 1, '5': 8, '10': 'isCurrentLocation'},
  ],
};

/// Descriptor for `WeatherMetadata`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherMetadataDescriptor =
    $convert.base64Decode('Cg9XZWF0aGVyTWV0YWRhdGESMgoUcHVibGljYXRpb25UaW1lc3RhbXAYASACKAlSFHB1YmxpY2'
        'F0aW9uVGltZXN0YW1wEhoKCGNpdHlOYW1lGAIgAigJUghjaXR5TmFtZRIiCgxsb2NhdGlvbk5h'
        'bWUYAyACKAlSDGxvY2F0aW9uTmFtZRIgCgtsb2NhdGlvbktleRgEIAEoCVILbG9jYXRpb25LZX'
        'kSLAoRaXNDdXJyZW50TG9jYXRpb24YBSABKAhSEWlzQ3VycmVudExvY2F0aW9u');

@$core.Deprecated('Use weatherUnitValueDescriptor instead')
const WeatherUnitValue$json = {
  '1': 'WeatherUnitValue',
  '2': [
    {'1': 'unit', '3': 1, '4': 2, '5': 9, '10': 'unit'},
    {'1': 'value', '3': 2, '4': 2, '5': 17, '10': 'value'},
  ],
};

/// Descriptor for `WeatherUnitValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherUnitValueDescriptor =
    $convert.base64Decode('ChBXZWF0aGVyVW5pdFZhbHVlEhIKBHVuaXQYASACKAlSBHVuaXQSFAoFdmFsdWUYAiACKBFSBX'
        'ZhbHVl');

@$core.Deprecated('Use weatherWarningsDescriptor instead')
const WeatherWarnings$json = {
  '1': 'WeatherWarnings',
  '2': [
    {'1': 'warning', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WeatherWarning', '10': 'warning'},
  ],
};

/// Descriptor for `WeatherWarnings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherWarningsDescriptor =
    $convert.base64Decode('Cg9XZWF0aGVyV2FybmluZ3MSMAoHd2FybmluZxgBIAMoCzIWLnhpYW9taS5XZWF0aGVyV2Fybm'
        'luZ1IHd2FybmluZw==');

@$core.Deprecated('Use weatherWarningDescriptor instead')
const WeatherWarning$json = {
  '1': 'WeatherWarning',
  '2': [
    {'1': 'type', '3': 1, '4': 2, '5': 9, '10': 'type'},
    {'1': 'level', '3': 2, '4': 2, '5': 9, '10': 'level'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'id', '3': 5, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `WeatherWarning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherWarningDescriptor =
    $convert.base64Decode('Cg5XZWF0aGVyV2FybmluZxISCgR0eXBlGAEgAigJUgR0eXBlEhQKBWxldmVsGAIgAigJUgVsZX'
        'ZlbBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSIAoLZGVzY3JpcHRpb24YBCABKAlSC2Rlc2NyaXB0'
        'aW9uEg4KAmlkGAUgASgJUgJpZA==');

@$core.Deprecated('Use weatherLocationsDescriptor instead')
const WeatherLocations$json = {
  '1': 'WeatherLocations',
  '2': [
    {'1': 'location', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.WeatherLocation', '10': 'location'},
  ],
};

/// Descriptor for `WeatherLocations`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherLocationsDescriptor =
    $convert.base64Decode('ChBXZWF0aGVyTG9jYXRpb25zEjMKCGxvY2F0aW9uGAEgAygLMhcueGlhb21pLldlYXRoZXJMb2'
        'NhdGlvblIIbG9jYXRpb24=');

@$core.Deprecated('Use weatherForecastDescriptor instead')
const WeatherForecast$json = {
  '1': 'WeatherForecast',
  '2': [
    {'1': 'metadata', '3': 1, '4': 2, '5': 11, '6': '.xiaomi.WeatherMetadata', '10': 'metadata'},
    {'1': 'entries', '3': 2, '4': 2, '5': 11, '6': '.xiaomi.ForecastEntries', '10': 'entries'},
  ],
};

/// Descriptor for `WeatherForecast`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherForecastDescriptor =
    $convert.base64Decode('Cg9XZWF0aGVyRm9yZWNhc3QSMwoIbWV0YWRhdGEYASACKAsyFy54aWFvbWkuV2VhdGhlck1ldG'
        'FkYXRhUghtZXRhZGF0YRIxCgdlbnRyaWVzGAIgAigLMhcueGlhb21pLkZvcmVjYXN0RW50cmll'
        'c1IHZW50cmllcw==');

@$core.Deprecated('Use forecastEntriesDescriptor instead')
const ForecastEntries$json = {
  '1': 'ForecastEntries',
  '2': [
    {'1': 'entry', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.ForecastEntry', '10': 'entry'},
  ],
};

/// Descriptor for `ForecastEntries`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forecastEntriesDescriptor =
    $convert.base64Decode('Cg9Gb3JlY2FzdEVudHJpZXMSKwoFZW50cnkYASADKAsyFS54aWFvbWkuRm9yZWNhc3RFbnRyeV'
        'IFZW50cnk=');

@$core.Deprecated('Use forecastEntryDescriptor instead')
const ForecastEntry$json = {
  '1': 'ForecastEntry',
  '2': [
    {'1': 'aqi', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'aqi'},
    {'1': 'conditionRange', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.WeatherRange', '10': 'conditionRange'},
    {'1': 'temperatureRange', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.WeatherRange', '10': 'temperatureRange'},
    {'1': 'temperatureSymbol', '3': 4, '4': 1, '5': 9, '10': 'temperatureSymbol'},
    {'1': 'sunriseSunset', '3': 5, '4': 1, '5': 11, '6': '.xiaomi.WeatherSunriseSunset', '10': 'sunriseSunset'},
    {'1': 'wind', '3': 6, '4': 1, '5': 11, '6': '.xiaomi.WeatherUnitValue', '10': 'wind'},
  ],
};

/// Descriptor for `ForecastEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forecastEntryDescriptor =
    $convert.base64Decode('Cg1Gb3JlY2FzdEVudHJ5EioKA2FxaRgBIAEoCzIYLnhpYW9taS5XZWF0aGVyVW5pdFZhbHVlUg'
        'NhcWkSPAoOY29uZGl0aW9uUmFuZ2UYAiABKAsyFC54aWFvbWkuV2VhdGhlclJhbmdlUg5jb25k'
        'aXRpb25SYW5nZRJAChB0ZW1wZXJhdHVyZVJhbmdlGAMgASgLMhQueGlhb21pLldlYXRoZXJSYW'
        '5nZVIQdGVtcGVyYXR1cmVSYW5nZRIsChF0ZW1wZXJhdHVyZVN5bWJvbBgEIAEoCVIRdGVtcGVy'
        'YXR1cmVTeW1ib2wSQgoNc3VucmlzZVN1bnNldBgFIAEoCzIcLnhpYW9taS5XZWF0aGVyU3Vucm'
        'lzZVN1bnNldFINc3VucmlzZVN1bnNldBIsCgR3aW5kGAYgASgLMhgueGlhb21pLldlYXRoZXJV'
        'bml0VmFsdWVSBHdpbmQ=');

@$core.Deprecated('Use weatherRangeDescriptor instead')
const WeatherRange$json = {
  '1': 'WeatherRange',
  '2': [
    {'1': 'from', '3': 1, '4': 2, '5': 17, '10': 'from'},
    {'1': 'to', '3': 2, '4': 2, '5': 17, '10': 'to'},
  ],
};

/// Descriptor for `WeatherRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherRangeDescriptor =
    $convert.base64Decode('CgxXZWF0aGVyUmFuZ2USEgoEZnJvbRgBIAIoEVIEZnJvbRIOCgJ0bxgCIAIoEVICdG8=');

@$core.Deprecated('Use weatherSunriseSunsetDescriptor instead')
const WeatherSunriseSunset$json = {
  '1': 'WeatherSunriseSunset',
  '2': [
    {'1': 'sunrise', '3': 1, '4': 2, '5': 9, '10': 'sunrise'},
    {'1': 'sunset', '3': 2, '4': 2, '5': 9, '10': 'sunset'},
  ],
};

/// Descriptor for `WeatherSunriseSunset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherSunriseSunsetDescriptor =
    $convert.base64Decode('ChRXZWF0aGVyU3VucmlzZVN1bnNldBIYCgdzdW5yaXNlGAEgAigJUgdzdW5yaXNlEhYKBnN1bn'
        'NldBgCIAIoCVIGc3Vuc2V0');

@$core.Deprecated('Use weatherLocationDescriptor instead')
const WeatherLocation$json = {
  '1': 'WeatherLocation',
  '2': [
    {'1': 'code', '3': 1, '4': 2, '5': 9, '10': 'code'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `WeatherLocation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherLocationDescriptor =
    $convert.base64Decode('Cg9XZWF0aGVyTG9jYXRpb24SEgoEY29kZRgBIAIoCVIEY29kZRISCgRuYW1lGAIgASgJUgRuYW'
        '1l');

@$core.Deprecated('Use weatherPrefsDescriptor instead')
const WeatherPrefs$json = {
  '1': 'WeatherPrefs',
  '2': [
    {'1': 'temperatureScale', '3': 1, '4': 1, '5': 13, '10': 'temperatureScale'},
    {'1': 'weatherWarningsEnabled', '3': 2, '4': 1, '5': 13, '10': 'weatherWarningsEnabled'},
  ],
};

/// Descriptor for `WeatherPrefs`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List weatherPrefsDescriptor =
    $convert.base64Decode('CgxXZWF0aGVyUHJlZnMSKgoQdGVtcGVyYXR1cmVTY2FsZRgBIAEoDVIQdGVtcGVyYXR1cmVTY2'
        'FsZRI2ChZ3ZWF0aGVyV2FybmluZ3NFbmFibGVkGAIgASgNUhZ3ZWF0aGVyV2FybmluZ3NFbmFi'
        'bGVk');
