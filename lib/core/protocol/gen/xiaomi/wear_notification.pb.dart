// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_notification.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Notification extends $pb.GeneratedMessage {
  factory Notification({
    NotificationId? openOnPhone,
    Notification2? notification2,
    NotificationDismiss? notificationDismiss,
    $core.bool? screenOnOnNotifications,
    $core.int? unknown8,
    ReplyMsg? cannedMessages,
    NotificationReply? notificationReply,
    $core.int? notificationReplyStatus,
    NotificationIconPackage? notificationIconReply,
    NotificationIconRequest? notificationIconRequest,
    NotificationIconPackage? notificationIconQuery,
  }) {
    final result = Notification._();
    if (openOnPhone != null) result.openOnPhone = openOnPhone;
    if (notification2 != null) result.notification2 = notification2;
    if (notificationDismiss != null) result.notificationDismiss = notificationDismiss;
    if (screenOnOnNotifications != null) result.screenOnOnNotifications = screenOnOnNotifications;
    if (unknown8 != null) result.unknown8 = unknown8;
    if (cannedMessages != null) result.cannedMessages = cannedMessages;
    if (notificationReply != null) result.notificationReply = notificationReply;
    if (notificationReplyStatus != null) result.notificationReplyStatus = notificationReplyStatus;
    if (notificationIconReply != null) result.notificationIconReply = notificationIconReply;
    if (notificationIconRequest != null) result.notificationIconRequest = notificationIconRequest;
    if (notificationIconQuery != null) result.notificationIconQuery = notificationIconQuery;
    return result;
  }

  Notification._();

  factory Notification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromBuffer(data, registry);
  factory Notification.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Notification',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Notification.$_createMessage)
    ..aOM<NotificationId>(2, _omitFieldNames ? '' : 'openOnPhone',
        protoName: 'openOnPhone', subBuilder: NotificationId.$_createMessage)
    ..aOM<Notification2>(3, _omitFieldNames ? '' : 'notification2', subBuilder: Notification2.$_createMessage)
    ..aOM<NotificationDismiss>(4, _omitFieldNames ? '' : 'notificationDismiss',
        protoName: 'notificationDismiss', subBuilder: NotificationDismiss.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'screenOnOnNotifications', protoName: 'screenOnOnNotifications')
    ..aI(8, _omitFieldNames ? '' : 'unknown8', fieldType: $pb.PbFieldType.OU3)
    ..aOM<ReplyMsg>(9, _omitFieldNames ? '' : 'cannedMessages',
        protoName: 'cannedMessages', subBuilder: ReplyMsg.$_createMessage)
    ..aOM<NotificationReply>(12, _omitFieldNames ? '' : 'notificationReply',
        protoName: 'notificationReply', subBuilder: NotificationReply.$_createMessage)
    ..aI(13, _omitFieldNames ? '' : 'notificationReplyStatus',
        protoName: 'notificationReplyStatus', fieldType: $pb.PbFieldType.OU3)
    ..aOM<NotificationIconPackage>(14, _omitFieldNames ? '' : 'notificationIconReply',
        protoName: 'notificationIconReply', subBuilder: NotificationIconPackage.$_createMessage)
    ..aOM<NotificationIconRequest>(15, _omitFieldNames ? '' : 'notificationIconRequest',
        protoName: 'notificationIconRequest', subBuilder: NotificationIconRequest.$_createMessage)
    ..aOM<NotificationIconPackage>(16, _omitFieldNames ? '' : 'notificationIconQuery',
        protoName: 'notificationIconQuery', subBuilder: NotificationIconPackage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification copyWith(void Function(Notification) updates) =>
      super.copyWith((message) => updates(message as Notification)) as Notification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification() / Notification.new instead')
  static Notification create() => Notification._();
  static $pb.GeneratedMessage $_createMessage() => Notification._();
  @$core.override
  Notification createEmptyInstance() => Notification._();
  @$core.pragma('dart2js:noInline')
  static Notification getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification>(Notification.$_createMessage);
  static Notification? _defaultInstance;

  /// 7, 8
  @$pb.TagNumber(2)
  NotificationId get openOnPhone => $_getN(0);
  @$pb.TagNumber(2)
  set openOnPhone(NotificationId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOpenOnPhone() => $_has(0);
  @$pb.TagNumber(2)
  void clearOpenOnPhone() => $_clearField(2);
  @$pb.TagNumber(2)
  NotificationId ensureOpenOnPhone() => $_ensure(0);

  @$pb.TagNumber(3)
  Notification2 get notification2 => $_getN(1);
  @$pb.TagNumber(3)
  set notification2(Notification2 value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasNotification2() => $_has(1);
  @$pb.TagNumber(3)
  void clearNotification2() => $_clearField(3);
  @$pb.TagNumber(3)
  Notification2 ensureNotification2() => $_ensure(1);

  @$pb.TagNumber(4)
  NotificationDismiss get notificationDismiss => $_getN(2);
  @$pb.TagNumber(4)
  set notificationDismiss(NotificationDismiss value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasNotificationDismiss() => $_has(2);
  @$pb.TagNumber(4)
  void clearNotificationDismiss() => $_clearField(4);
  @$pb.TagNumber(4)
  NotificationDismiss ensureNotificationDismiss() => $_ensure(2);

  @$pb.TagNumber(7)
  $core.bool get screenOnOnNotifications => $_getBF(3);
  @$pb.TagNumber(7)
  set screenOnOnNotifications($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(7)
  $core.bool hasScreenOnOnNotifications() => $_has(3);
  @$pb.TagNumber(7)
  void clearScreenOnOnNotifications() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get unknown8 => $_getIZ(4);
  @$pb.TagNumber(8)
  set unknown8($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(8)
  $core.bool hasUnknown8() => $_has(4);
  @$pb.TagNumber(8)
  void clearUnknown8() => $_clearField(8);

  /// 7, 9 get | 7, 12 set
  @$pb.TagNumber(9)
  ReplyMsg get cannedMessages => $_getN(5);
  @$pb.TagNumber(9)
  set cannedMessages(ReplyMsg value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCannedMessages() => $_has(5);
  @$pb.TagNumber(9)
  void clearCannedMessages() => $_clearField(9);
  @$pb.TagNumber(9)
  ReplyMsg ensureCannedMessages() => $_ensure(5);

  /// 7, 13
  @$pb.TagNumber(12)
  NotificationReply get notificationReply => $_getN(6);
  @$pb.TagNumber(12)
  set notificationReply(NotificationReply value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasNotificationReply() => $_has(6);
  @$pb.TagNumber(12)
  void clearNotificationReply() => $_clearField(12);
  @$pb.TagNumber(12)
  NotificationReply ensureNotificationReply() => $_ensure(6);

  /// 7, 14
  @$pb.TagNumber(13)
  $core.int get notificationReplyStatus => $_getIZ(7);
  @$pb.TagNumber(13)
  set notificationReplyStatus($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(13)
  $core.bool hasNotificationReplyStatus() => $_has(7);
  @$pb.TagNumber(13)
  void clearNotificationReplyStatus() => $_clearField(13);

  /// 7, 15
  @$pb.TagNumber(14)
  NotificationIconPackage get notificationIconReply => $_getN(8);
  @$pb.TagNumber(14)
  set notificationIconReply(NotificationIconPackage value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasNotificationIconReply() => $_has(8);
  @$pb.TagNumber(14)
  void clearNotificationIconReply() => $_clearField(14);
  @$pb.TagNumber(14)
  NotificationIconPackage ensureNotificationIconReply() => $_ensure(8);

  /// 7, 15
  @$pb.TagNumber(15)
  NotificationIconRequest get notificationIconRequest => $_getN(9);
  @$pb.TagNumber(15)
  set notificationIconRequest(NotificationIconRequest value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasNotificationIconRequest() => $_has(9);
  @$pb.TagNumber(15)
  void clearNotificationIconRequest() => $_clearField(15);
  @$pb.TagNumber(15)
  NotificationIconRequest ensureNotificationIconRequest() => $_ensure(9);

  /// 7, 16
  @$pb.TagNumber(16)
  NotificationIconPackage get notificationIconQuery => $_getN(10);
  @$pb.TagNumber(16)
  set notificationIconQuery(NotificationIconPackage value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasNotificationIconQuery() => $_has(10);
  @$pb.TagNumber(16)
  void clearNotificationIconQuery() => $_clearField(16);
  @$pb.TagNumber(16)
  NotificationIconPackage ensureNotificationIconQuery() => $_ensure(10);
}

class Notification2 extends $pb.GeneratedMessage {
  factory Notification2({
    Notification3? notification3,
  }) {
    final result = Notification2._();
    if (notification3 != null) result.notification3 = notification3;
    return result;
  }

  Notification2._();

  factory Notification2.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification2()..mergeFromBuffer(data, registry);
  factory Notification2.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification2()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Notification2',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Notification2.$_createMessage)
    ..aOM<Notification3>(1, _omitFieldNames ? '' : 'notification3', subBuilder: Notification3.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification2 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification2 copyWith(void Function(Notification2) updates) =>
      super.copyWith((message) => updates(message as Notification2)) as Notification2;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification2() / Notification2.new instead')
  static Notification2 create() => Notification2._();
  static $pb.GeneratedMessage $_createMessage() => Notification2._();
  @$core.override
  Notification2 createEmptyInstance() => Notification2._();
  @$core.pragma('dart2js:noInline')
  static Notification2 getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification2>(Notification2.$_createMessage);
  static Notification2? _defaultInstance;

  @$pb.TagNumber(1)
  Notification3 get notification3 => $_getN(0);
  @$pb.TagNumber(1)
  set notification3(Notification3 value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification3() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification3() => $_clearField(1);
  @$pb.TagNumber(1)
  Notification3 ensureNotification3() => $_ensure(0);
}

class Notification3 extends $pb.GeneratedMessage {
  factory Notification3({
    $core.String? package,
    $core.String? appName,
    $core.String? title,
    $core.String? unknown4,
    $core.String? body,
    $core.String? timestamp,
    $core.int? id,
    $core.bool? isCall,
    $core.bool? repliesAllowed,
    $core.String? key,
    $core.bool? openOnPhone,
  }) {
    final result = Notification3._();
    if (package != null) result.package = package;
    if (appName != null) result.appName = appName;
    if (title != null) result.title = title;
    if (unknown4 != null) result.unknown4 = unknown4;
    if (body != null) result.body = body;
    if (timestamp != null) result.timestamp = timestamp;
    if (id != null) result.id = id;
    if (isCall != null) result.isCall = isCall;
    if (repliesAllowed != null) result.repliesAllowed = repliesAllowed;
    if (key != null) result.key = key;
    if (openOnPhone != null) result.openOnPhone = openOnPhone;
    return result;
  }

  Notification3._();

  factory Notification3.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification3()..mergeFromBuffer(data, registry);
  factory Notification3.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification3()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Notification3',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: Notification3.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'package')
    ..aOS(2, _omitFieldNames ? '' : 'appName', protoName: 'appName')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'unknown4')
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..aOS(6, _omitFieldNames ? '' : 'timestamp')
    ..aI(7, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOB(8, _omitFieldNames ? '' : 'isCall', protoName: 'isCall')
    ..aOB(11, _omitFieldNames ? '' : 'repliesAllowed', protoName: 'repliesAllowed')
    ..aOS(12, _omitFieldNames ? '' : 'key')
    ..aOB(13, _omitFieldNames ? '' : 'openOnPhone', protoName: 'openOnPhone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification3 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification3 copyWith(void Function(Notification3) updates) =>
      super.copyWith((message) => updates(message as Notification3)) as Notification3;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification3() / Notification3.new instead')
  static Notification3 create() => Notification3._();
  static $pb.GeneratedMessage $_createMessage() => Notification3._();
  @$core.override
  Notification3 createEmptyInstance() => Notification3._();
  @$core.pragma('dart2js:noInline')
  static Notification3 getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification3>(Notification3.$_createMessage);
  static Notification3? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get package => $_getSZ(0);
  @$pb.TagNumber(1)
  set package($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackage() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackage() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get appName => $_getSZ(1);
  @$pb.TagNumber(2)
  set appName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAppName() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get unknown4 => $_getSZ(3);
  @$pb.TagNumber(4)
  set unknown4($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnknown4() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnknown4() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get timestamp => $_getSZ(5);
  @$pb.TagNumber(6)
  set timestamp($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimestamp() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimestamp() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get id => $_getIZ(6);
  @$pb.TagNumber(7)
  set id($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasId() => $_has(6);
  @$pb.TagNumber(7)
  void clearId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isCall => $_getBF(7);
  @$pb.TagNumber(8)
  set isCall($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsCall() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsCall() => $_clearField(8);

  @$pb.TagNumber(11)
  $core.bool get repliesAllowed => $_getBF(8);
  @$pb.TagNumber(11)
  set repliesAllowed($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(11)
  $core.bool hasRepliesAllowed() => $_has(8);
  @$pb.TagNumber(11)
  void clearRepliesAllowed() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get key => $_getSZ(9);
  @$pb.TagNumber(12)
  set key($core.String value) => $_setString(9, value);
  @$pb.TagNumber(12)
  $core.bool hasKey() => $_has(9);
  @$pb.TagNumber(12)
  void clearKey() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get openOnPhone => $_getBF(10);
  @$pb.TagNumber(13)
  set openOnPhone($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(13)
  $core.bool hasOpenOnPhone() => $_has(10);
  @$pb.TagNumber(13)
  void clearOpenOnPhone() => $_clearField(13);
}

class NotificationDismiss extends $pb.GeneratedMessage {
  factory NotificationDismiss({
    $core.Iterable<NotificationId>? notificationId,
  }) {
    final result = NotificationDismiss._();
    if (notificationId != null) result.notificationId.addAll(notificationId);
    return result;
  }

  NotificationDismiss._();

  factory NotificationDismiss.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDismiss()..mergeFromBuffer(data, registry);
  factory NotificationDismiss.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationDismiss()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationDismiss',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: NotificationDismiss.$_createMessage)
    ..pPM<NotificationId>(1, _omitFieldNames ? '' : 'notificationId',
        protoName: 'notificationId', subBuilder: NotificationId.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDismiss clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationDismiss copyWith(void Function(NotificationDismiss) updates) =>
      super.copyWith((message) => updates(message as NotificationDismiss)) as NotificationDismiss;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotificationDismiss() / NotificationDismiss.new instead')
  static NotificationDismiss create() => NotificationDismiss._();
  static $pb.GeneratedMessage $_createMessage() => NotificationDismiss._();
  @$core.override
  NotificationDismiss createEmptyInstance() => NotificationDismiss._();
  @$core.pragma('dart2js:noInline')
  static NotificationDismiss getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotificationDismiss>(NotificationDismiss.$_createMessage);
  static NotificationDismiss? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<NotificationId> get notificationId => $_getList(0);
}

class NotificationId extends $pb.GeneratedMessage {
  factory NotificationId({
    $core.int? id,
    $core.String? package,
    $core.String? key,
  }) {
    final result = NotificationId._();
    if (id != null) result.id = id;
    if (package != null) result.package = package;
    if (key != null) result.key = key;
    return result;
  }

  NotificationId._();

  factory NotificationId.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationId()..mergeFromBuffer(data, registry);
  factory NotificationId.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationId()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationId',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: NotificationId.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'package')
    ..aOS(4, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationId clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationId copyWith(void Function(NotificationId) updates) =>
      super.copyWith((message) => updates(message as NotificationId)) as NotificationId;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotificationId() / NotificationId.new instead')
  static NotificationId create() => NotificationId._();
  static $pb.GeneratedMessage $_createMessage() => NotificationId._();
  @$core.override
  NotificationId createEmptyInstance() => NotificationId._();
  @$core.pragma('dart2js:noInline')
  static NotificationId getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotificationId>(NotificationId.$_createMessage);
  static NotificationId? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get package => $_getSZ(1);
  @$pb.TagNumber(2)
  set package($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPackage() => $_has(1);
  @$pb.TagNumber(2)
  void clearPackage() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.String get key => $_getSZ(2);
  @$pb.TagNumber(4)
  set key($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasKey() => $_has(2);
  @$pb.TagNumber(4)
  void clearKey() => $_clearField(4);
}

class ReplyMsg extends $pb.GeneratedMessage {
  factory ReplyMsg({
    $core.int? minReplies,
    $core.Iterable<$core.String>? reply,
    $core.int? maxReplies,
  }) {
    final result = ReplyMsg._();
    if (minReplies != null) result.minReplies = minReplies;
    if (reply != null) result.reply.addAll(reply);
    if (maxReplies != null) result.maxReplies = maxReplies;
    return result;
  }

  ReplyMsg._();

  factory ReplyMsg.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyMsg()..mergeFromBuffer(data, registry);
  factory ReplyMsg.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplyMsg()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReplyMsg',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: ReplyMsg.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'minReplies', protoName: 'minReplies', fieldType: $pb.PbFieldType.OU3)
    ..pPS(2, _omitFieldNames ? '' : 'reply')
    ..aI(3, _omitFieldNames ? '' : 'maxReplies', protoName: 'maxReplies', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyMsg clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplyMsg copyWith(void Function(ReplyMsg) updates) =>
      super.copyWith((message) => updates(message as ReplyMsg)) as ReplyMsg;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReplyMsg() / ReplyMsg.new instead')
  static ReplyMsg create() => ReplyMsg._();
  static $pb.GeneratedMessage $_createMessage() => ReplyMsg._();
  @$core.override
  ReplyMsg createEmptyInstance() => ReplyMsg._();
  @$core.pragma('dart2js:noInline')
  static ReplyMsg getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReplyMsg>(ReplyMsg.$_createMessage);
  static ReplyMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get minReplies => $_getIZ(0);
  @$pb.TagNumber(1)
  set minReplies($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinReplies() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinReplies() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get reply => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get maxReplies => $_getIZ(2);
  @$pb.TagNumber(3)
  set maxReplies($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMaxReplies() => $_has(2);
  @$pb.TagNumber(3)
  void clearMaxReplies() => $_clearField(3);
}

class NotificationIconRequest extends $pb.GeneratedMessage {
  factory NotificationIconRequest({
    $core.int? status,
    $core.int? pixelFormat,
    $core.int? size,
  }) {
    final result = NotificationIconRequest._();
    if (status != null) result.status = status;
    if (pixelFormat != null) result.pixelFormat = pixelFormat;
    if (size != null) result.size = size;
    return result;
  }

  NotificationIconRequest._();

  factory NotificationIconRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationIconRequest()..mergeFromBuffer(data, registry);
  factory NotificationIconRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationIconRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationIconRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: NotificationIconRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'pixelFormat', protoName: 'pixelFormat', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'size', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationIconRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationIconRequest copyWith(void Function(NotificationIconRequest) updates) =>
      super.copyWith((message) => updates(message as NotificationIconRequest)) as NotificationIconRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotificationIconRequest() / NotificationIconRequest.new instead')
  static NotificationIconRequest create() => NotificationIconRequest._();
  static $pb.GeneratedMessage $_createMessage() => NotificationIconRequest._();
  @$core.override
  NotificationIconRequest createEmptyInstance() => NotificationIconRequest._();
  @$core.pragma('dart2js:noInline')
  static NotificationIconRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationIconRequest>(NotificationIconRequest.$_createMessage);
  static NotificationIconRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get status => $_getIZ(0);
  @$pb.TagNumber(1)
  set status($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get pixelFormat => $_getIZ(1);
  @$pb.TagNumber(2)
  set pixelFormat($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPixelFormat() => $_has(1);
  @$pb.TagNumber(2)
  void clearPixelFormat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get size => $_getIZ(2);
  @$pb.TagNumber(3)
  set size($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);
}

class NotificationReply extends $pb.GeneratedMessage {
  factory NotificationReply({
    $core.int? unknown1,
    $core.String? message,
    $core.int? unknown3,
    $core.String? number,
  }) {
    final result = NotificationReply._();
    if (unknown1 != null) result.unknown1 = unknown1;
    if (message != null) result.message = message;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (number != null) result.number = number;
    return result;
  }

  NotificationReply._();

  factory NotificationReply.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationReply()..mergeFromBuffer(data, registry);
  factory NotificationReply.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationReply()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationReply',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: NotificationReply.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'number')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationReply clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationReply copyWith(void Function(NotificationReply) updates) =>
      super.copyWith((message) => updates(message as NotificationReply)) as NotificationReply;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotificationReply() / NotificationReply.new instead')
  static NotificationReply create() => NotificationReply._();
  static $pb.GeneratedMessage $_createMessage() => NotificationReply._();
  @$core.override
  NotificationReply createEmptyInstance() => NotificationReply._();
  @$core.pragma('dart2js:noInline')
  static NotificationReply getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotificationReply>(NotificationReply.$_createMessage);
  static NotificationReply? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get number => $_getSZ(3);
  @$pb.TagNumber(4)
  set number($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearNumber() => $_clearField(4);
}

class NotificationIconPackage extends $pb.GeneratedMessage {
  factory NotificationIconPackage({
    $core.String? package,
  }) {
    final result = NotificationIconPackage._();
    if (package != null) result.package = package;
    return result;
  }

  NotificationIconPackage._();

  factory NotificationIconPackage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationIconPackage()..mergeFromBuffer(data, registry);
  factory NotificationIconPackage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationIconPackage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationIconPackage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: NotificationIconPackage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'package')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationIconPackage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationIconPackage copyWith(void Function(NotificationIconPackage) updates) =>
      super.copyWith((message) => updates(message as NotificationIconPackage)) as NotificationIconPackage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotificationIconPackage() / NotificationIconPackage.new instead')
  static NotificationIconPackage create() => NotificationIconPackage._();
  static $pb.GeneratedMessage $_createMessage() => NotificationIconPackage._();
  @$core.override
  NotificationIconPackage createEmptyInstance() => NotificationIconPackage._();
  @$core.pragma('dart2js:noInline')
  static NotificationIconPackage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationIconPackage>(NotificationIconPackage.$_createMessage);
  static NotificationIconPackage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get package => $_getSZ(0);
  @$pb.TagNumber(1)
  set package($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackage() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackage() => $_clearField(1);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
