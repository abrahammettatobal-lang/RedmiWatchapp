// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_account.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Account extends $pb.GeneratedMessage {
  factory Account({
    $core.String? userId,
    $core.int? status,
    Auth_AppVerify? appVerify,
    Auth_DeviceVerify? deviceVerify,
    Auth_AppConfirm? appConfirm,
    Auth_DeviceConfirm? authStep4,
  }) {
    final result = Account._();
    if (userId != null) result.userId = userId;
    if (status != null) result.status = status;
    if (appVerify != null) result.appVerify = appVerify;
    if (deviceVerify != null) result.deviceVerify = deviceVerify;
    if (appConfirm != null) result.appConfirm = appConfirm;
    if (authStep4 != null) result.authStep4 = authStep4;
    return result;
  }

  Account._();

  factory Account.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromBuffer(data, registry);
  factory Account.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Account',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Account.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'userId', protoName: 'userId')
    ..aI(8, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..aOM<Auth_AppVerify>(30, _omitFieldNames ? '' : 'appVerify',
        protoName: 'appVerify', subBuilder: Auth_AppVerify.$_createMessage)
    ..aOM<Auth_DeviceVerify>(31, _omitFieldNames ? '' : 'deviceVerify',
        protoName: 'deviceVerify', subBuilder: Auth_DeviceVerify.$_createMessage)
    ..aOM<Auth_AppConfirm>(32, _omitFieldNames ? '' : 'appConfirm',
        protoName: 'appConfirm', subBuilder: Auth_AppConfirm.$_createMessage)
    ..aOM<Auth_DeviceConfirm>(33, _omitFieldNames ? '' : 'authStep4',
        protoName: 'authStep4', subBuilder: Auth_DeviceConfirm.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account copyWith(void Function(Account) updates) =>
      super.copyWith((message) => updates(message as Account)) as Account;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Account() / Account.new instead')
  static Account create() => Account._();
  static $pb.GeneratedMessage $_createMessage() => Account._();
  @$core.override
  Account createEmptyInstance() => Account._();
  @$core.pragma('dart2js:noInline')
  static Account getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Account>(Account.$_createMessage);
  static Account? _defaultInstance;

  @$pb.TagNumber(7)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(7)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(7)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(7)
  void clearUserId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get status => $_getIZ(1);
  @$pb.TagNumber(8)
  set status($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  /// 1, 26
  @$pb.TagNumber(30)
  Auth_AppVerify get appVerify => $_getN(2);
  @$pb.TagNumber(30)
  set appVerify(Auth_AppVerify value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasAppVerify() => $_has(2);
  @$pb.TagNumber(30)
  void clearAppVerify() => $_clearField(30);
  @$pb.TagNumber(30)
  Auth_AppVerify ensureAppVerify() => $_ensure(2);

  @$pb.TagNumber(31)
  Auth_DeviceVerify get deviceVerify => $_getN(3);
  @$pb.TagNumber(31)
  set deviceVerify(Auth_DeviceVerify value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasDeviceVerify() => $_has(3);
  @$pb.TagNumber(31)
  void clearDeviceVerify() => $_clearField(31);
  @$pb.TagNumber(31)
  Auth_DeviceVerify ensureDeviceVerify() => $_ensure(3);

  /// 1, 27
  @$pb.TagNumber(32)
  Auth_AppConfirm get appConfirm => $_getN(4);
  @$pb.TagNumber(32)
  set appConfirm(Auth_AppConfirm value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasAppConfirm() => $_has(4);
  @$pb.TagNumber(32)
  void clearAppConfirm() => $_clearField(32);
  @$pb.TagNumber(32)
  Auth_AppConfirm ensureAppConfirm() => $_ensure(4);

  @$pb.TagNumber(33)
  Auth_DeviceConfirm get authStep4 => $_getN(5);
  @$pb.TagNumber(33)
  set authStep4(Auth_DeviceConfirm value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasAuthStep4() => $_has(5);
  @$pb.TagNumber(33)
  void clearAuthStep4() => $_clearField(33);
  @$pb.TagNumber(33)
  Auth_DeviceConfirm ensureAuthStep4() => $_ensure(5);
}

class CompanionDevice extends $pb.GeneratedMessage {
  factory CompanionDevice({
    $core.int? unknown1,
    $core.double? phoneApiLevel,
    $core.String? phoneName,
    $core.int? unknown3,
    $core.String? region,
  }) {
    final result = CompanionDevice._();
    if (unknown1 != null) result.unknown1 = unknown1;
    if (phoneApiLevel != null) result.phoneApiLevel = phoneApiLevel;
    if (phoneName != null) result.phoneName = phoneName;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (region != null) result.region = region;
    return result;
  }

  CompanionDevice._();

  factory CompanionDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionDevice()..mergeFromBuffer(data, registry);
  factory CompanionDevice.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionDevice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CompanionDevice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: CompanionDevice.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.QU3)
    ..aD(2, _omitFieldNames ? '' : 'phoneApiLevel', protoName: 'phoneApiLevel', fieldType: $pb.PbFieldType.QF)
    ..aQS(3, _omitFieldNames ? '' : 'phoneName', protoName: 'phoneName')
    ..aI(4, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.QU3)
    ..aQS(5, _omitFieldNames ? '' : 'region');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionDevice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionDevice copyWith(void Function(CompanionDevice) updates) =>
      super.copyWith((message) => updates(message as CompanionDevice)) as CompanionDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CompanionDevice() / CompanionDevice.new instead')
  static CompanionDevice create() => CompanionDevice._();
  static $pb.GeneratedMessage $_createMessage() => CompanionDevice._();
  @$core.override
  CompanionDevice createEmptyInstance() => CompanionDevice._();
  @$core.pragma('dart2js:noInline')
  static CompanionDevice getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CompanionDevice>(CompanionDevice.$_createMessage);
  static CompanionDevice? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get phoneApiLevel => $_getN(1);
  @$pb.TagNumber(2)
  set phoneApiLevel($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPhoneApiLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearPhoneApiLevel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get phoneName => $_getSZ(2);
  @$pb.TagNumber(3)
  set phoneName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPhoneName() => $_has(2);
  @$pb.TagNumber(3)
  void clearPhoneName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get unknown3 => $_getIZ(3);
  @$pb.TagNumber(4)
  set unknown3($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnknown3() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnknown3() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get region => $_getSZ(4);
  @$pb.TagNumber(5)
  set region($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRegion() => $_has(4);
  @$pb.TagNumber(5)
  void clearRegion() => $_clearField(5);
}

class Auth_AppVerify extends $pb.GeneratedMessage {
  factory Auth_AppVerify({
    $core.List<$core.int>? nonce,
    $core.String? deviceId,
    $core.bool? checkDynamicCode,
  }) {
    final result = Auth_AppVerify._();
    if (nonce != null) result.nonce = nonce;
    if (deviceId != null) result.deviceId = deviceId;
    if (checkDynamicCode != null) result.checkDynamicCode = checkDynamicCode;
    return result;
  }

  Auth_AppVerify._();

  factory Auth_AppVerify.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_AppVerify()..mergeFromBuffer(data, registry);
  factory Auth_AppVerify.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_AppVerify()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth.AppVerify',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Auth_AppVerify.$_createMessage)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.QY)
    ..aOS(2, _omitFieldNames ? '' : 'deviceId', protoName: 'deviceId')
    ..aOB(3, _omitFieldNames ? '' : 'checkDynamicCode');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_AppVerify clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_AppVerify copyWith(void Function(Auth_AppVerify) updates) =>
      super.copyWith((message) => updates(message as Auth_AppVerify)) as Auth_AppVerify;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Auth_AppVerify() / Auth_AppVerify.new instead')
  static Auth_AppVerify create() => Auth_AppVerify._();
  static $pb.GeneratedMessage $_createMessage() => Auth_AppVerify._();
  @$core.override
  Auth_AppVerify createEmptyInstance() => Auth_AppVerify._();
  @$core.pragma('dart2js:noInline')
  static Auth_AppVerify getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth_AppVerify>(Auth_AppVerify.$_createMessage);
  static Auth_AppVerify? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);

  /// Phone identity, required by Wear OS watches (eg. Xiaomi Watch 5) - without it they
  /// reply with a status instead of a WatchNonce. Unset elsewhere, so the wire format is unchanged.
  @$pb.TagNumber(2)
  $core.String get deviceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set deviceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get checkDynamicCode => $_getBF(2);
  @$pb.TagNumber(3)
  set checkDynamicCode($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCheckDynamicCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearCheckDynamicCode() => $_clearField(3);
}

class Auth_DeviceVerify extends $pb.GeneratedMessage {
  factory Auth_DeviceVerify({
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? hmac,
  }) {
    final result = Auth_DeviceVerify._();
    if (nonce != null) result.nonce = nonce;
    if (hmac != null) result.hmac = hmac;
    return result;
  }

  Auth_DeviceVerify._();

  factory Auth_DeviceVerify.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_DeviceVerify()..mergeFromBuffer(data, registry);
  factory Auth_DeviceVerify.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_DeviceVerify()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth.DeviceVerify',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Auth_DeviceVerify.$_createMessage)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.QY)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'hmac', $pb.PbFieldType.QY);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_DeviceVerify clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_DeviceVerify copyWith(void Function(Auth_DeviceVerify) updates) =>
      super.copyWith((message) => updates(message as Auth_DeviceVerify)) as Auth_DeviceVerify;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Auth_DeviceVerify() / Auth_DeviceVerify.new instead')
  static Auth_DeviceVerify create() => Auth_DeviceVerify._();
  static $pb.GeneratedMessage $_createMessage() => Auth_DeviceVerify._();
  @$core.override
  Auth_DeviceVerify createEmptyInstance() => Auth_DeviceVerify._();
  @$core.pragma('dart2js:noInline')
  static Auth_DeviceVerify getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth_DeviceVerify>(Auth_DeviceVerify.$_createMessage);
  static Auth_DeviceVerify? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get hmac => $_getN(1);
  @$pb.TagNumber(2)
  set hmac($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHmac() => $_has(1);
  @$pb.TagNumber(2)
  void clearHmac() => $_clearField(2);
}

class Auth_AppConfirm extends $pb.GeneratedMessage {
  factory Auth_AppConfirm({
    $core.List<$core.int>? encryptedNonces,
    $core.List<$core.int>? encryptedDeviceInfo,
  }) {
    final result = Auth_AppConfirm._();
    if (encryptedNonces != null) result.encryptedNonces = encryptedNonces;
    if (encryptedDeviceInfo != null) result.encryptedDeviceInfo = encryptedDeviceInfo;
    return result;
  }

  Auth_AppConfirm._();

  factory Auth_AppConfirm.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_AppConfirm()..mergeFromBuffer(data, registry);
  factory Auth_AppConfirm.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_AppConfirm()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth.AppConfirm',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Auth_AppConfirm.$_createMessage)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'encryptedNonces', $pb.PbFieldType.QY,
        protoName: 'encryptedNonces')
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'encryptedDeviceInfo', $pb.PbFieldType.QY,
        protoName: 'encryptedDeviceInfo');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_AppConfirm clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_AppConfirm copyWith(void Function(Auth_AppConfirm) updates) =>
      super.copyWith((message) => updates(message as Auth_AppConfirm)) as Auth_AppConfirm;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Auth_AppConfirm() / Auth_AppConfirm.new instead')
  static Auth_AppConfirm create() => Auth_AppConfirm._();
  static $pb.GeneratedMessage $_createMessage() => Auth_AppConfirm._();
  @$core.override
  Auth_AppConfirm createEmptyInstance() => Auth_AppConfirm._();
  @$core.pragma('dart2js:noInline')
  static Auth_AppConfirm getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth_AppConfirm>(Auth_AppConfirm.$_createMessage);
  static Auth_AppConfirm? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get encryptedNonces => $_getN(0);
  @$pb.TagNumber(1)
  set encryptedNonces($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEncryptedNonces() => $_has(0);
  @$pb.TagNumber(1)
  void clearEncryptedNonces() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get encryptedDeviceInfo => $_getN(1);
  @$pb.TagNumber(2)
  set encryptedDeviceInfo($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEncryptedDeviceInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearEncryptedDeviceInfo() => $_clearField(2);
}

class Auth_DeviceConfirm extends $pb.GeneratedMessage {
  factory Auth_DeviceConfirm({
    $core.bool? unknown1,
    $core.int? deviceCapability,
    $core.int? deviceCapability2,
  }) {
    final result = Auth_DeviceConfirm._();
    if (unknown1 != null) result.unknown1 = unknown1;
    if (deviceCapability != null) result.deviceCapability = deviceCapability;
    if (deviceCapability2 != null) result.deviceCapability2 = deviceCapability2;
    return result;
  }

  Auth_DeviceConfirm._();

  factory Auth_DeviceConfirm.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_DeviceConfirm()..mergeFromBuffer(data, registry);
  factory Auth_DeviceConfirm.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth_DeviceConfirm()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth.DeviceConfirm',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Auth_DeviceConfirm.$_createMessage)
    ..a<$core.bool>(1, _omitFieldNames ? '' : 'unknown1', $pb.PbFieldType.QB)
    ..aI(2, _omitFieldNames ? '' : 'deviceCapability', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'deviceCapability2',
        protoName: 'device_capability_2', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_DeviceConfirm clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth_DeviceConfirm copyWith(void Function(Auth_DeviceConfirm) updates) =>
      super.copyWith((message) => updates(message as Auth_DeviceConfirm)) as Auth_DeviceConfirm;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Auth_DeviceConfirm() / Auth_DeviceConfirm.new instead')
  static Auth_DeviceConfirm create() => Auth_DeviceConfirm._();
  static $pb.GeneratedMessage $_createMessage() => Auth_DeviceConfirm._();
  @$core.override
  Auth_DeviceConfirm createEmptyInstance() => Auth_DeviceConfirm._();
  @$core.pragma('dart2js:noInline')
  static Auth_DeviceConfirm getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth_DeviceConfirm>(Auth_DeviceConfirm.$_createMessage);
  static Auth_DeviceConfirm? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get unknown1 => $_getBF(0);
  @$pb.TagNumber(1)
  set unknown1($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deviceCapability => $_getIZ(1);
  @$pb.TagNumber(2)
  set deviceCapability($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceCapability() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceCapability() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get deviceCapability2 => $_getIZ(2);
  @$pb.TagNumber(3)
  set deviceCapability2($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceCapability2() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceCapability2() => $_clearField(3);
}

class Auth extends $pb.GeneratedMessage {
  factory Auth() => Auth._();

  Auth._();

  factory Auth.fromBuffer($core.List<$core.int> data, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth()..mergeFromBuffer(data, registry);
  factory Auth.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Auth()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Auth.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Auth copyWith(void Function(Auth) updates) => super.copyWith((message) => updates(message as Auth)) as Auth;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Auth() / Auth.new instead')
  static Auth create() => Auth._();
  static $pb.GeneratedMessage $_createMessage() => Auth._();
  @$core.override
  Auth createEmptyInstance() => Auth._();
  @$core.pragma('dart2js:noInline')
  static Auth getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth>(Auth.$_createMessage);
  static Auth? _defaultInstance;
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
