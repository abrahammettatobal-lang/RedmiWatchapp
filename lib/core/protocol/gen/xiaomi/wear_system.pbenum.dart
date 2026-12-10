// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_system.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Notification / vibration category ids shared by CustomVibrationPattern.type and
/// VibrationNotificationType.notificationType. The fields stay uint32 - proto2 closed enums drop
/// unknown values (and the raw int) on the wire - so map to this enum with forNumber() in code.
class VibrationType extends $pb.ProtobufEnum {
  static const VibrationType VIBRATION_TYPE_NONE = VibrationType._(0, _omitEnumNames ? '' : 'VIBRATION_TYPE_NONE');
  static const VibrationType VIBRATION_TYPE_CALL = VibrationType._(1, _omitEnumNames ? '' : 'VIBRATION_TYPE_CALL');
  static const VibrationType VIBRATION_TYPE_TASK = VibrationType._(2, _omitEnumNames ? '' : 'VIBRATION_TYPE_TASK');
  static const VibrationType VIBRATION_TYPE_ALARM = VibrationType._(3, _omitEnumNames ? '' : 'VIBRATION_TYPE_ALARM');
  static const VibrationType VIBRATION_TYPE_NOTIFICATION =
      VibrationType._(4, _omitEnumNames ? '' : 'VIBRATION_TYPE_NOTIFICATION');
  static const VibrationType VIBRATION_TYPE_STANDING =
      VibrationType._(5, _omitEnumNames ? '' : 'VIBRATION_TYPE_STANDING');
  static const VibrationType VIBRATION_TYPE_SMS = VibrationType._(6, _omitEnumNames ? '' : 'VIBRATION_TYPE_SMS');
  static const VibrationType VIBRATION_TYPE_GOAL = VibrationType._(7, _omitEnumNames ? '' : 'VIBRATION_TYPE_GOAL');
  static const VibrationType VIBRATION_TYPE_EVENT = VibrationType._(8, _omitEnumNames ? '' : 'VIBRATION_TYPE_EVENT');

  static const $core.List<VibrationType> values = <VibrationType>[
    VIBRATION_TYPE_NONE,
    VIBRATION_TYPE_CALL,
    VIBRATION_TYPE_TASK,
    VIBRATION_TYPE_ALARM,
    VIBRATION_TYPE_NOTIFICATION,
    VIBRATION_TYPE_STANDING,
    VIBRATION_TYPE_SMS,
    VIBRATION_TYPE_GOAL,
    VIBRATION_TYPE_EVENT,
  ];

  static final $core.List<VibrationType?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 8);
  static VibrationType? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const VibrationType._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
