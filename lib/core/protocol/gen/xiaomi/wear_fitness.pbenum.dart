// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_fitness.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Spo2Mode extends $pb.ProtobufEnum {
  static const Spo2Mode SPO2_MODE_OFF = Spo2Mode._(0, _omitEnumNames ? '' : 'SPO2_MODE_OFF');
  static const Spo2Mode SPO2_MODE_SLEEP_ONLY = Spo2Mode._(1, _omitEnumNames ? '' : 'SPO2_MODE_SLEEP_ONLY');
  static const Spo2Mode SPO2_MODE_ALL_DAY = Spo2Mode._(2, _omitEnumNames ? '' : 'SPO2_MODE_ALL_DAY');

  static const $core.List<Spo2Mode> values = <Spo2Mode>[
    SPO2_MODE_OFF,
    SPO2_MODE_SLEEP_ONLY,
    SPO2_MODE_ALL_DAY,
  ];

  static final $core.List<Spo2Mode?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Spo2Mode? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Spo2Mode._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
