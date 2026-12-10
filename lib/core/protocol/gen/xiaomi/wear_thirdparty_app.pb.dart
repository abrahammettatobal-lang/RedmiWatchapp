// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_thirdparty_app.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Rpk extends $pb.GeneratedMessage {
  factory Rpk({
    RpkList? rpkList,
    RpkInfo? rpkInfo,
    RpkInstallStart? rpkInstallStart,
    RpkInfoList? rpkDel,
    RpkLaunch? rpkLaunch,
    RpkSessionEnd? rpkSessionEnd,
    RpkMessage? rpkMessage,
  }) {
    final result = Rpk._();
    if (rpkList != null) result.rpkList = rpkList;
    if (rpkInfo != null) result.rpkInfo = rpkInfo;
    if (rpkInstallStart != null) result.rpkInstallStart = rpkInstallStart;
    if (rpkDel != null) result.rpkDel = rpkDel;
    if (rpkLaunch != null) result.rpkLaunch = rpkLaunch;
    if (rpkSessionEnd != null) result.rpkSessionEnd = rpkSessionEnd;
    if (rpkMessage != null) result.rpkMessage = rpkMessage;
    return result;
  }

  Rpk._();

  factory Rpk.fromBuffer($core.List<$core.int> data, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Rpk()..mergeFromBuffer(data, registry);
  factory Rpk.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Rpk()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Rpk',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Rpk.$_createMessage)
    ..aOM<RpkList>(1, _omitFieldNames ? '' : 'rpkList', protoName: 'rpkList', subBuilder: RpkList.$_createMessage)
    ..aOM<RpkInfo>(2, _omitFieldNames ? '' : 'rpkInfo', protoName: 'rpkInfo', subBuilder: RpkInfo.$_createMessage)
    ..aOM<RpkInstallStart>(3, _omitFieldNames ? '' : 'rpkInstallStart',
        protoName: 'rpkInstallStart', subBuilder: RpkInstallStart.$_createMessage)
    ..aOM<RpkInfoList>(5, _omitFieldNames ? '' : 'rpkDel', protoName: 'rpkDel', subBuilder: RpkInfoList.$_createMessage)
    ..aOM<RpkLaunch>(6, _omitFieldNames ? '' : 'rpkLaunch',
        protoName: 'rpkLaunch', subBuilder: RpkLaunch.$_createMessage)
    ..aOM<RpkSessionEnd>(8, _omitFieldNames ? '' : 'rpkSessionEnd',
        protoName: 'rpkSessionEnd', subBuilder: RpkSessionEnd.$_createMessage)
    ..aOM<RpkMessage>(9, _omitFieldNames ? '' : 'rpkMessage',
        protoName: 'rpkMessage', subBuilder: RpkMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rpk clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rpk copyWith(void Function(Rpk) updates) => super.copyWith((message) => updates(message as Rpk)) as Rpk;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Rpk() / Rpk.new instead')
  static Rpk create() => Rpk._();
  static $pb.GeneratedMessage $_createMessage() => Rpk._();
  @$core.override
  Rpk createEmptyInstance() => Rpk._();
  @$core.pragma('dart2js:noInline')
  static Rpk getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Rpk>(Rpk.$_createMessage);
  static Rpk? _defaultInstance;

  @$pb.TagNumber(1)
  RpkList get rpkList => $_getN(0);
  @$pb.TagNumber(1)
  set rpkList(RpkList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRpkList() => $_has(0);
  @$pb.TagNumber(1)
  void clearRpkList() => $_clearField(1);
  @$pb.TagNumber(1)
  RpkList ensureRpkList() => $_ensure(0);

  @$pb.TagNumber(2)
  RpkInfo get rpkInfo => $_getN(1);
  @$pb.TagNumber(2)
  set rpkInfo(RpkInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRpkInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearRpkInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  RpkInfo ensureRpkInfo() => $_ensure(1);

  @$pb.TagNumber(3)
  RpkInstallStart get rpkInstallStart => $_getN(2);
  @$pb.TagNumber(3)
  set rpkInstallStart(RpkInstallStart value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRpkInstallStart() => $_has(2);
  @$pb.TagNumber(3)
  void clearRpkInstallStart() => $_clearField(3);
  @$pb.TagNumber(3)
  RpkInstallStart ensureRpkInstallStart() => $_ensure(2);

  @$pb.TagNumber(5)
  RpkInfoList get rpkDel => $_getN(3);
  @$pb.TagNumber(5)
  set rpkDel(RpkInfoList value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRpkDel() => $_has(3);
  @$pb.TagNumber(5)
  void clearRpkDel() => $_clearField(5);
  @$pb.TagNumber(5)
  RpkInfoList ensureRpkDel() => $_ensure(3);

  /// 20, 4 - launch the wear app before messaging it; band answers 20, 6 with rpkDel set to the app
  @$pb.TagNumber(6)
  RpkLaunch get rpkLaunch => $_getN(4);
  @$pb.TagNumber(6)
  set rpkLaunch(RpkLaunch value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRpkLaunch() => $_has(4);
  @$pb.TagNumber(6)
  void clearRpkLaunch() => $_clearField(6);
  @$pb.TagNumber(6)
  RpkLaunch ensureRpkLaunch() => $_ensure(4);

  /// 20, 7 - end of a message session
  @$pb.TagNumber(8)
  RpkSessionEnd get rpkSessionEnd => $_getN(5);
  @$pb.TagNumber(8)
  set rpkSessionEnd(RpkSessionEnd value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRpkSessionEnd() => $_has(5);
  @$pb.TagNumber(8)
  void clearRpkSessionEnd() => $_clearField(8);
  @$pb.TagNumber(8)
  RpkSessionEnd ensureRpkSessionEnd() => $_ensure(5);

  /// 20, 8 - message for the wear app
  @$pb.TagNumber(9)
  RpkMessage get rpkMessage => $_getN(6);
  @$pb.TagNumber(9)
  set rpkMessage(RpkMessage value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasRpkMessage() => $_has(6);
  @$pb.TagNumber(9)
  void clearRpkMessage() => $_clearField(9);
  @$pb.TagNumber(9)
  RpkMessage ensureRpkMessage() => $_ensure(6);
}

class RpkLaunch extends $pb.GeneratedMessage {
  factory RpkLaunch({
    RpkInfoList? app,
    $core.String? wearPackage,
  }) {
    final result = RpkLaunch._();
    if (app != null) result.app = app;
    if (wearPackage != null) result.wearPackage = wearPackage;
    return result;
  }

  RpkLaunch._();

  factory RpkLaunch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkLaunch()..mergeFromBuffer(data, registry);
  factory RpkLaunch.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkLaunch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkLaunch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: RpkLaunch.$_createMessage)
    ..aOM<RpkInfoList>(1, _omitFieldNames ? '' : 'app', subBuilder: RpkInfoList.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'wearPackage', protoName: 'wearPackage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkLaunch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkLaunch copyWith(void Function(RpkLaunch) updates) =>
      super.copyWith((message) => updates(message as RpkLaunch)) as RpkLaunch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkLaunch() / RpkLaunch.new instead')
  static RpkLaunch create() => RpkLaunch._();
  static $pb.GeneratedMessage $_createMessage() => RpkLaunch._();
  @$core.override
  RpkLaunch createEmptyInstance() => RpkLaunch._();
  @$core.pragma('dart2js:noInline')
  static RpkLaunch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkLaunch>(RpkLaunch.$_createMessage);
  static RpkLaunch? _defaultInstance;

  @$pb.TagNumber(1)
  RpkInfoList get app => $_getN(0);
  @$pb.TagNumber(1)
  set app(RpkInfoList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApp() => $_has(0);
  @$pb.TagNumber(1)
  void clearApp() => $_clearField(1);
  @$pb.TagNumber(1)
  RpkInfoList ensureApp() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get wearPackage => $_getSZ(1);
  @$pb.TagNumber(2)
  set wearPackage($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWearPackage() => $_has(1);
  @$pb.TagNumber(2)
  void clearWearPackage() => $_clearField(2);
}

class RpkSessionEnd extends $pb.GeneratedMessage {
  factory RpkSessionEnd({
    RpkInfoList? app,
    $core.int? unknown2,
  }) {
    final result = RpkSessionEnd._();
    if (app != null) result.app = app;
    if (unknown2 != null) result.unknown2 = unknown2;
    return result;
  }

  RpkSessionEnd._();

  factory RpkSessionEnd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkSessionEnd()..mergeFromBuffer(data, registry);
  factory RpkSessionEnd.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkSessionEnd()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkSessionEnd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RpkSessionEnd.$_createMessage)
    ..aOM<RpkInfoList>(1, _omitFieldNames ? '' : 'app', subBuilder: RpkInfoList.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkSessionEnd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkSessionEnd copyWith(void Function(RpkSessionEnd) updates) =>
      super.copyWith((message) => updates(message as RpkSessionEnd)) as RpkSessionEnd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkSessionEnd() / RpkSessionEnd.new instead')
  static RpkSessionEnd create() => RpkSessionEnd._();
  static $pb.GeneratedMessage $_createMessage() => RpkSessionEnd._();
  @$core.override
  RpkSessionEnd createEmptyInstance() => RpkSessionEnd._();
  @$core.pragma('dart2js:noInline')
  static RpkSessionEnd getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkSessionEnd>(RpkSessionEnd.$_createMessage);
  static RpkSessionEnd? _defaultInstance;

  @$pb.TagNumber(1)
  RpkInfoList get app => $_getN(0);
  @$pb.TagNumber(1)
  set app(RpkInfoList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApp() => $_has(0);
  @$pb.TagNumber(1)
  void clearApp() => $_clearField(1);
  @$pb.TagNumber(1)
  RpkInfoList ensureApp() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);
}

class RpkMessage extends $pb.GeneratedMessage {
  factory RpkMessage({
    RpkInfoList? app,
    $core.List<$core.int>? payload,
  }) {
    final result = RpkMessage._();
    if (app != null) result.app = app;
    if (payload != null) result.payload = payload;
    return result;
  }

  RpkMessage._();

  factory RpkMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkMessage()..mergeFromBuffer(data, registry);
  factory RpkMessage.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RpkMessage.$_createMessage)
    ..aOM<RpkInfoList>(1, _omitFieldNames ? '' : 'app', subBuilder: RpkInfoList.$_createMessage)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkMessage copyWith(void Function(RpkMessage) updates) =>
      super.copyWith((message) => updates(message as RpkMessage)) as RpkMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkMessage() / RpkMessage.new instead')
  static RpkMessage create() => RpkMessage._();
  static $pb.GeneratedMessage $_createMessage() => RpkMessage._();
  @$core.override
  RpkMessage createEmptyInstance() => RpkMessage._();
  @$core.pragma('dart2js:noInline')
  static RpkMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkMessage>(RpkMessage.$_createMessage);
  static RpkMessage? _defaultInstance;

  @$pb.TagNumber(1)
  RpkInfoList get app => $_getN(0);
  @$pb.TagNumber(1)
  set app(RpkInfoList value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApp() => $_has(0);
  @$pb.TagNumber(1)
  void clearApp() => $_clearField(1);
  @$pb.TagNumber(1)
  RpkInfoList ensureApp() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get payload => $_getN(1);
  @$pb.TagNumber(2)
  set payload($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPayload() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayload() => $_clearField(2);
}

class RpkList extends $pb.GeneratedMessage {
  factory RpkList({
    $core.Iterable<RpkInfoList>? rpkInfo,
  }) {
    final result = RpkList._();
    if (rpkInfo != null) result.rpkInfo.addAll(rpkInfo);
    return result;
  }

  RpkList._();

  factory RpkList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkList()..mergeFromBuffer(data, registry);
  factory RpkList.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: RpkList.$_createMessage)
    ..pPM<RpkInfoList>(1, _omitFieldNames ? '' : 'rpkInfo',
        protoName: 'rpkInfo', subBuilder: RpkInfoList.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkList copyWith(void Function(RpkList) updates) =>
      super.copyWith((message) => updates(message as RpkList)) as RpkList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkList() / RpkList.new instead')
  static RpkList create() => RpkList._();
  static $pb.GeneratedMessage $_createMessage() => RpkList._();
  @$core.override
  RpkList createEmptyInstance() => RpkList._();
  @$core.pragma('dart2js:noInline')
  static RpkList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkList>(RpkList.$_createMessage);
  static RpkList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RpkInfoList> get rpkInfo => $_getList(0);
}

class RpkInfo extends $pb.GeneratedMessage {
  factory RpkInfo({
    $core.String? id,
    $core.int? unknown2,
    $core.int? size,
  }) {
    final result = RpkInfo._();
    if (id != null) result.id = id;
    if (unknown2 != null) result.unknown2 = unknown2;
    if (size != null) result.size = size;
    return result;
  }

  RpkInfo._();

  factory RpkInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInfo()..mergeFromBuffer(data, registry);
  factory RpkInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: RpkInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'size', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInfo copyWith(void Function(RpkInfo) updates) =>
      super.copyWith((message) => updates(message as RpkInfo)) as RpkInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkInfo() / RpkInfo.new instead')
  static RpkInfo create() => RpkInfo._();
  static $pb.GeneratedMessage $_createMessage() => RpkInfo._();
  @$core.override
  RpkInfo createEmptyInstance() => RpkInfo._();
  @$core.pragma('dart2js:noInline')
  static RpkInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkInfo>(RpkInfo.$_createMessage);
  static RpkInfo? _defaultInstance;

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
  $core.int get size => $_getIZ(2);
  @$pb.TagNumber(3)
  set size($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);
}

class RpkInfoList extends $pb.GeneratedMessage {
  factory RpkInfoList({
    $core.String? id,
    $core.List<$core.int>? sha,
    $core.int? unknown3,
    $core.int? unknown4,
    $core.String? name,
  }) {
    final result = RpkInfoList._();
    if (id != null) result.id = id;
    if (sha != null) result.sha = sha;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (unknown4 != null) result.unknown4 = unknown4;
    if (name != null) result.name = name;
    return result;
  }

  RpkInfoList._();

  factory RpkInfoList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInfoList()..mergeFromBuffer(data, registry);
  factory RpkInfoList.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInfoList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkInfoList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RpkInfoList.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'sha', $pb.PbFieldType.OY)
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'unknown4', fieldType: $pb.PbFieldType.OU3)
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInfoList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInfoList copyWith(void Function(RpkInfoList) updates) =>
      super.copyWith((message) => updates(message as RpkInfoList)) as RpkInfoList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkInfoList() / RpkInfoList.new instead')
  static RpkInfoList create() => RpkInfoList._();
  static $pb.GeneratedMessage $_createMessage() => RpkInfoList._();
  @$core.override
  RpkInfoList createEmptyInstance() => RpkInfoList._();
  @$core.pragma('dart2js:noInline')
  static RpkInfoList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkInfoList>(RpkInfoList.$_createMessage);
  static RpkInfoList? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get sha => $_getN(1);
  @$pb.TagNumber(2)
  set sha($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSha() => $_has(1);
  @$pb.TagNumber(2)
  void clearSha() => $_clearField(2);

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

  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(4);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);
}

class RpkInstallStart extends $pb.GeneratedMessage {
  factory RpkInstallStart({
    $core.int? cmd,
  }) {
    final result = RpkInstallStart._();
    if (cmd != null) result.cmd = cmd;
    return result;
  }

  RpkInstallStart._();

  factory RpkInstallStart.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInstallStart()..mergeFromBuffer(data, registry);
  factory RpkInstallStart.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RpkInstallStart()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RpkInstallStart',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RpkInstallStart.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cmd', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInstallStart clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpkInstallStart copyWith(void Function(RpkInstallStart) updates) =>
      super.copyWith((message) => updates(message as RpkInstallStart)) as RpkInstallStart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RpkInstallStart() / RpkInstallStart.new instead')
  static RpkInstallStart create() => RpkInstallStart._();
  static $pb.GeneratedMessage $_createMessage() => RpkInstallStart._();
  @$core.override
  RpkInstallStart createEmptyInstance() => RpkInstallStart._();
  @$core.pragma('dart2js:noInline')
  static RpkInstallStart getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpkInstallStart>(RpkInstallStart.$_createMessage);
  static RpkInstallStart? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmd => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmd($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmd() => $_clearField(1);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
