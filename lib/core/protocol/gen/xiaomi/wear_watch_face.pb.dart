// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_watch_face.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Watchface extends $pb.GeneratedMessage {
  factory Watchface({
    WatchfaceList? watchfaceList,
    $core.String? watchfaceId,
    $core.int? ack,
    $core.int? installStatus,
    WatchfaceInstallStart? watchfaceInstallStart,
    WatchfaceInstallFinish? watchfaceInstallFinish,
  }) {
    final result = Watchface._();
    if (watchfaceList != null) result.watchfaceList = watchfaceList;
    if (watchfaceId != null) result.watchfaceId = watchfaceId;
    if (ack != null) result.ack = ack;
    if (installStatus != null) result.installStatus = installStatus;
    if (watchfaceInstallStart != null) result.watchfaceInstallStart = watchfaceInstallStart;
    if (watchfaceInstallFinish != null) result.watchfaceInstallFinish = watchfaceInstallFinish;
    return result;
  }

  Watchface._();

  factory Watchface.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Watchface()..mergeFromBuffer(data, registry);
  factory Watchface.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Watchface()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Watchface',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Watchface.$_createMessage)
    ..aOM<WatchfaceList>(1, _omitFieldNames ? '' : 'watchfaceList',
        protoName: 'watchfaceList', subBuilder: WatchfaceList.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'watchfaceId', protoName: 'watchfaceId')
    ..aI(4, _omitFieldNames ? '' : 'ack', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'installStatus', protoName: 'installStatus', fieldType: $pb.PbFieldType.OU3)
    ..aOM<WatchfaceInstallStart>(6, _omitFieldNames ? '' : 'watchfaceInstallStart',
        protoName: 'watchfaceInstallStart', subBuilder: WatchfaceInstallStart.$_createMessage)
    ..aOM<WatchfaceInstallFinish>(7, _omitFieldNames ? '' : 'watchfaceInstallFinish',
        protoName: 'watchfaceInstallFinish', subBuilder: WatchfaceInstallFinish.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Watchface clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Watchface copyWith(void Function(Watchface) updates) =>
      super.copyWith((message) => updates(message as Watchface)) as Watchface;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Watchface() / Watchface.new instead')
  static Watchface create() => Watchface._();
  static $pb.GeneratedMessage $_createMessage() => Watchface._();
  @$core.override
  Watchface createEmptyInstance() => Watchface._();
  @$core.pragma('dart2js:noInline')
  static Watchface getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Watchface>(Watchface.$_createMessage);
  static Watchface? _defaultInstance;

  @$pb.TagNumber(1)
  WatchfaceList get watchfaceList => $_getN(0);
  @$pb.TagNumber(1)
  set watchfaceList(WatchfaceList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWatchfaceList() => $_has(0);
  @$pb.TagNumber(1)
  void clearWatchfaceList() => $_clearField(1);
  @$pb.TagNumber(1)
  WatchfaceList ensureWatchfaceList() => $_ensure(0);

  /// 4, 2 delete | 4, 1 set
  @$pb.TagNumber(2)
  $core.String get watchfaceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set watchfaceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWatchfaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearWatchfaceId() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.int get ack => $_getIZ(2);
  @$pb.TagNumber(4)
  set ack($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(4)
  $core.bool hasAck() => $_has(2);
  @$pb.TagNumber(4)
  void clearAck() => $_clearField(4);

  /// 4, 4
  @$pb.TagNumber(5)
  $core.int get installStatus => $_getIZ(3);
  @$pb.TagNumber(5)
  set installStatus($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasInstallStatus() => $_has(3);
  @$pb.TagNumber(5)
  void clearInstallStatus() => $_clearField(5);

  @$pb.TagNumber(6)
  WatchfaceInstallStart get watchfaceInstallStart => $_getN(4);
  @$pb.TagNumber(6)
  set watchfaceInstallStart(WatchfaceInstallStart value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasWatchfaceInstallStart() => $_has(4);
  @$pb.TagNumber(6)
  void clearWatchfaceInstallStart() => $_clearField(6);
  @$pb.TagNumber(6)
  WatchfaceInstallStart ensureWatchfaceInstallStart() => $_ensure(4);

  @$pb.TagNumber(7)
  WatchfaceInstallFinish get watchfaceInstallFinish => $_getN(5);
  @$pb.TagNumber(7)
  set watchfaceInstallFinish(WatchfaceInstallFinish value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasWatchfaceInstallFinish() => $_has(5);
  @$pb.TagNumber(7)
  void clearWatchfaceInstallFinish() => $_clearField(7);
  @$pb.TagNumber(7)
  WatchfaceInstallFinish ensureWatchfaceInstallFinish() => $_ensure(5);
}

class WatchfaceList extends $pb.GeneratedMessage {
  factory WatchfaceList({
    $core.Iterable<WatchfaceInfo>? watchface,
  }) {
    final result = WatchfaceList._();
    if (watchface != null) result.watchface.addAll(watchface);
    return result;
  }

  WatchfaceList._();

  factory WatchfaceList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceList()..mergeFromBuffer(data, registry);
  factory WatchfaceList.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchfaceList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WatchfaceList.$_createMessage)
    ..pPM<WatchfaceInfo>(1, _omitFieldNames ? '' : 'watchface', subBuilder: WatchfaceInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceList copyWith(void Function(WatchfaceList) updates) =>
      super.copyWith((message) => updates(message as WatchfaceList)) as WatchfaceList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchfaceList() / WatchfaceList.new instead')
  static WatchfaceList create() => WatchfaceList._();
  static $pb.GeneratedMessage $_createMessage() => WatchfaceList._();
  @$core.override
  WatchfaceList createEmptyInstance() => WatchfaceList._();
  @$core.pragma('dart2js:noInline')
  static WatchfaceList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WatchfaceList>(WatchfaceList.$_createMessage);
  static WatchfaceList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WatchfaceInfo> get watchface => $_getList(0);
}

class WatchfaceInfo extends $pb.GeneratedMessage {
  factory WatchfaceInfo({
    $core.String? id,
    $core.String? name,
    $core.bool? active,
    $core.bool? canDelete,
    $core.int? unknown5,
    $core.int? unknown6,
    $core.int? unknown11,
  }) {
    final result = WatchfaceInfo._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (active != null) result.active = active;
    if (canDelete != null) result.canDelete = canDelete;
    if (unknown5 != null) result.unknown5 = unknown5;
    if (unknown6 != null) result.unknown6 = unknown6;
    if (unknown11 != null) result.unknown11 = unknown11;
    return result;
  }

  WatchfaceInfo._();

  factory WatchfaceInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInfo()..mergeFromBuffer(data, registry);
  factory WatchfaceInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchfaceInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WatchfaceInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOB(3, _omitFieldNames ? '' : 'active')
    ..aOB(4, _omitFieldNames ? '' : 'canDelete', protoName: 'canDelete')
    ..aI(5, _omitFieldNames ? '' : 'unknown5', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'unknown6', fieldType: $pb.PbFieldType.OU3)
    ..aI(11, _omitFieldNames ? '' : 'unknown11', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInfo copyWith(void Function(WatchfaceInfo) updates) =>
      super.copyWith((message) => updates(message as WatchfaceInfo)) as WatchfaceInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchfaceInfo() / WatchfaceInfo.new instead')
  static WatchfaceInfo create() => WatchfaceInfo._();
  static $pb.GeneratedMessage $_createMessage() => WatchfaceInfo._();
  @$core.override
  WatchfaceInfo createEmptyInstance() => WatchfaceInfo._();
  @$core.pragma('dart2js:noInline')
  static WatchfaceInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WatchfaceInfo>(WatchfaceInfo.$_createMessage);
  static WatchfaceInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get active => $_getBF(2);
  @$pb.TagNumber(3)
  set active($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActive() => $_has(2);
  @$pb.TagNumber(3)
  void clearActive() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get canDelete => $_getBF(3);
  @$pb.TagNumber(4)
  set canDelete($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCanDelete() => $_has(3);
  @$pb.TagNumber(4)
  void clearCanDelete() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get unknown5 => $_getIZ(4);
  @$pb.TagNumber(5)
  set unknown5($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnknown5() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnknown5() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get unknown6 => $_getIZ(5);
  @$pb.TagNumber(6)
  set unknown6($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnknown6() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnknown6() => $_clearField(6);

  @$pb.TagNumber(11)
  $core.int get unknown11 => $_getIZ(6);
  @$pb.TagNumber(11)
  set unknown11($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(11)
  $core.bool hasUnknown11() => $_has(6);
  @$pb.TagNumber(11)
  void clearUnknown11() => $_clearField(11);
}

class WatchfaceInstallStart extends $pb.GeneratedMessage {
  factory WatchfaceInstallStart({
    $core.String? id,
    $core.int? size,
  }) {
    final result = WatchfaceInstallStart._();
    if (id != null) result.id = id;
    if (size != null) result.size = size;
    return result;
  }

  WatchfaceInstallStart._();

  factory WatchfaceInstallStart.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInstallStart()..mergeFromBuffer(data, registry);
  factory WatchfaceInstallStart.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInstallStart()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchfaceInstallStart',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WatchfaceInstallStart.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'size', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInstallStart clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInstallStart copyWith(void Function(WatchfaceInstallStart) updates) =>
      super.copyWith((message) => updates(message as WatchfaceInstallStart)) as WatchfaceInstallStart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchfaceInstallStart() / WatchfaceInstallStart.new instead')
  static WatchfaceInstallStart create() => WatchfaceInstallStart._();
  static $pb.GeneratedMessage $_createMessage() => WatchfaceInstallStart._();
  @$core.override
  WatchfaceInstallStart createEmptyInstance() => WatchfaceInstallStart._();
  @$core.pragma('dart2js:noInline')
  static WatchfaceInstallStart getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchfaceInstallStart>(WatchfaceInstallStart.$_createMessage);
  static WatchfaceInstallStart? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get size => $_getIZ(1);
  @$pb.TagNumber(2)
  set size($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearSize() => $_clearField(2);
}

class WatchfaceInstallFinish extends $pb.GeneratedMessage {
  factory WatchfaceInstallFinish({
    $core.String? id,
    $core.int? unknown2,
    $core.int? unknown3,
    $core.int? unknown4,
  }) {
    final result = WatchfaceInstallFinish._();
    if (id != null) result.id = id;
    if (unknown2 != null) result.unknown2 = unknown2;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (unknown4 != null) result.unknown4 = unknown4;
    return result;
  }

  WatchfaceInstallFinish._();

  factory WatchfaceInstallFinish.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInstallFinish()..mergeFromBuffer(data, registry);
  factory WatchfaceInstallFinish.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchfaceInstallFinish()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchfaceInstallFinish',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WatchfaceInstallFinish.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'unknown4', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInstallFinish clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchfaceInstallFinish copyWith(void Function(WatchfaceInstallFinish) updates) =>
      super.copyWith((message) => updates(message as WatchfaceInstallFinish)) as WatchfaceInstallFinish;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchfaceInstallFinish() / WatchfaceInstallFinish.new instead')
  static WatchfaceInstallFinish create() => WatchfaceInstallFinish._();
  static $pb.GeneratedMessage $_createMessage() => WatchfaceInstallFinish._();
  @$core.override
  WatchfaceInstallFinish createEmptyInstance() => WatchfaceInstallFinish._();
  @$core.pragma('dart2js:noInline')
  static WatchfaceInstallFinish getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchfaceInstallFinish>(WatchfaceInstallFinish.$_createMessage);
  static WatchfaceInstallFinish? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get unknown4 => $_getIZ(3);
  @$pb.TagNumber(4)
  set unknown4($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnknown4() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnknown4() => $_clearField(4);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
