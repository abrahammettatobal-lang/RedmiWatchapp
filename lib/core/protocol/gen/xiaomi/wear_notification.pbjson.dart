// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_notification.proto.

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

@$core.Deprecated('Use notificationDescriptor instead')
const Notification$json = {
  '1': 'Notification',
  '2': [
    {'1': 'openOnPhone', '3': 2, '4': 1, '5': 11, '6': '.xiaomi.NotificationId', '10': 'openOnPhone'},
    {'1': 'notification2', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.Notification2', '10': 'notification2'},
    {
      '1': 'notificationDismiss',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.NotificationDismiss',
      '10': 'notificationDismiss'
    },
    {'1': 'screenOnOnNotifications', '3': 7, '4': 1, '5': 8, '10': 'screenOnOnNotifications'},
    {'1': 'unknown8', '3': 8, '4': 1, '5': 13, '10': 'unknown8'},
    {'1': 'cannedMessages', '3': 9, '4': 1, '5': 11, '6': '.xiaomi.ReplyMsg', '10': 'cannedMessages'},
    {'1': 'notificationReply', '3': 12, '4': 1, '5': 11, '6': '.xiaomi.NotificationReply', '10': 'notificationReply'},
    {'1': 'notificationReplyStatus', '3': 13, '4': 1, '5': 13, '10': 'notificationReplyStatus'},
    {
      '1': 'notificationIconReply',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.NotificationIconPackage',
      '10': 'notificationIconReply'
    },
    {
      '1': 'notificationIconRequest',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.NotificationIconRequest',
      '10': 'notificationIconRequest'
    },
    {
      '1': 'notificationIconQuery',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.xiaomi.NotificationIconPackage',
      '10': 'notificationIconQuery'
    },
  ],
};

/// Descriptor for `Notification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDescriptor =
    $convert.base64Decode('CgxOb3RpZmljYXRpb24SOAoLb3Blbk9uUGhvbmUYAiABKAsyFi54aWFvbWkuTm90aWZpY2F0aW'
        '9uSWRSC29wZW5PblBob25lEjsKDW5vdGlmaWNhdGlvbjIYAyABKAsyFS54aWFvbWkuTm90aWZp'
        'Y2F0aW9uMlINbm90aWZpY2F0aW9uMhJNChNub3RpZmljYXRpb25EaXNtaXNzGAQgASgLMhsueG'
        'lhb21pLk5vdGlmaWNhdGlvbkRpc21pc3NSE25vdGlmaWNhdGlvbkRpc21pc3MSOAoXc2NyZWVu'
        'T25Pbk5vdGlmaWNhdGlvbnMYByABKAhSF3NjcmVlbk9uT25Ob3RpZmljYXRpb25zEhoKCHVua2'
        '5vd244GAggASgNUgh1bmtub3duOBI4Cg5jYW5uZWRNZXNzYWdlcxgJIAEoCzIQLnhpYW9taS5S'
        'ZXBseU1zZ1IOY2FubmVkTWVzc2FnZXMSRwoRbm90aWZpY2F0aW9uUmVwbHkYDCABKAsyGS54aW'
        'FvbWkuTm90aWZpY2F0aW9uUmVwbHlSEW5vdGlmaWNhdGlvblJlcGx5EjgKF25vdGlmaWNhdGlv'
        'blJlcGx5U3RhdHVzGA0gASgNUhdub3RpZmljYXRpb25SZXBseVN0YXR1cxJVChVub3RpZmljYX'
        'Rpb25JY29uUmVwbHkYDiABKAsyHy54aWFvbWkuTm90aWZpY2F0aW9uSWNvblBhY2thZ2VSFW5v'
        'dGlmaWNhdGlvbkljb25SZXBseRJZChdub3RpZmljYXRpb25JY29uUmVxdWVzdBgPIAEoCzIfLn'
        'hpYW9taS5Ob3RpZmljYXRpb25JY29uUmVxdWVzdFIXbm90aWZpY2F0aW9uSWNvblJlcXVlc3QS'
        'VQoVbm90aWZpY2F0aW9uSWNvblF1ZXJ5GBAgASgLMh8ueGlhb21pLk5vdGlmaWNhdGlvbkljb2'
        '5QYWNrYWdlUhVub3RpZmljYXRpb25JY29uUXVlcnk=');

@$core.Deprecated('Use notification2Descriptor instead')
const Notification2$json = {
  '1': 'Notification2',
  '2': [
    {'1': 'notification3', '3': 1, '4': 1, '5': 11, '6': '.xiaomi.Notification3', '10': 'notification3'},
  ],
};

/// Descriptor for `Notification2`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notification2Descriptor =
    $convert.base64Decode('Cg1Ob3RpZmljYXRpb24yEjsKDW5vdGlmaWNhdGlvbjMYASABKAsyFS54aWFvbWkuTm90aWZpY2'
        'F0aW9uM1INbm90aWZpY2F0aW9uMw==');

@$core.Deprecated('Use notification3Descriptor instead')
const Notification3$json = {
  '1': 'Notification3',
  '2': [
    {'1': 'package', '3': 1, '4': 1, '5': 9, '10': 'package'},
    {'1': 'appName', '3': 2, '4': 1, '5': 9, '10': 'appName'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'unknown4', '3': 4, '4': 1, '5': 9, '10': 'unknown4'},
    {'1': 'body', '3': 5, '4': 1, '5': 9, '10': 'body'},
    {'1': 'timestamp', '3': 6, '4': 1, '5': 9, '10': 'timestamp'},
    {'1': 'id', '3': 7, '4': 1, '5': 13, '10': 'id'},
    {'1': 'isCall', '3': 8, '4': 1, '5': 8, '10': 'isCall'},
    {'1': 'repliesAllowed', '3': 11, '4': 1, '5': 8, '10': 'repliesAllowed'},
    {'1': 'key', '3': 12, '4': 1, '5': 9, '10': 'key'},
    {'1': 'openOnPhone', '3': 13, '4': 1, '5': 8, '10': 'openOnPhone'},
  ],
};

/// Descriptor for `Notification3`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notification3Descriptor =
    $convert.base64Decode('Cg1Ob3RpZmljYXRpb24zEhgKB3BhY2thZ2UYASABKAlSB3BhY2thZ2USGAoHYXBwTmFtZRgCIA'
        'EoCVIHYXBwTmFtZRIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSGgoIdW5rbm93bjQYBCABKAlSCHVu'
        'a25vd240EhIKBGJvZHkYBSABKAlSBGJvZHkSHAoJdGltZXN0YW1wGAYgASgJUgl0aW1lc3RhbX'
        'ASDgoCaWQYByABKA1SAmlkEhYKBmlzQ2FsbBgIIAEoCFIGaXNDYWxsEiYKDnJlcGxpZXNBbGxv'
        'd2VkGAsgASgIUg5yZXBsaWVzQWxsb3dlZBIQCgNrZXkYDCABKAlSA2tleRIgCgtvcGVuT25QaG'
        '9uZRgNIAEoCFILb3Blbk9uUGhvbmU=');

@$core.Deprecated('Use notificationDismissDescriptor instead')
const NotificationDismiss$json = {
  '1': 'NotificationDismiss',
  '2': [
    {'1': 'notificationId', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.NotificationId', '10': 'notificationId'},
  ],
};

/// Descriptor for `NotificationDismiss`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDismissDescriptor =
    $convert.base64Decode('ChNOb3RpZmljYXRpb25EaXNtaXNzEj4KDm5vdGlmaWNhdGlvbklkGAEgAygLMhYueGlhb21pLk'
        '5vdGlmaWNhdGlvbklkUg5ub3RpZmljYXRpb25JZA==');

@$core.Deprecated('Use notificationIdDescriptor instead')
const NotificationId$json = {
  '1': 'NotificationId',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'package', '3': 2, '4': 1, '5': 9, '10': 'package'},
    {'1': 'key', '3': 4, '4': 1, '5': 9, '10': 'key'},
  ],
};

/// Descriptor for `NotificationId`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationIdDescriptor =
    $convert.base64Decode('Cg5Ob3RpZmljYXRpb25JZBIOCgJpZBgBIAEoDVICaWQSGAoHcGFja2FnZRgCIAEoCVIHcGFja2'
        'FnZRIQCgNrZXkYBCABKAlSA2tleQ==');

@$core.Deprecated('Use replyMsgDescriptor instead')
const ReplyMsg$json = {
  '1': 'ReplyMsg',
  '2': [
    {'1': 'minReplies', '3': 1, '4': 1, '5': 13, '10': 'minReplies'},
    {'1': 'reply', '3': 2, '4': 3, '5': 9, '10': 'reply'},
    {'1': 'maxReplies', '3': 3, '4': 1, '5': 13, '10': 'maxReplies'},
  ],
};

/// Descriptor for `ReplyMsg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List replyMsgDescriptor =
    $convert.base64Decode('CghSZXBseU1zZxIeCgptaW5SZXBsaWVzGAEgASgNUgptaW5SZXBsaWVzEhQKBXJlcGx5GAIgAy'
        'gJUgVyZXBseRIeCgptYXhSZXBsaWVzGAMgASgNUgptYXhSZXBsaWVz');

@$core.Deprecated('Use notificationIconRequestDescriptor instead')
const NotificationIconRequest$json = {
  '1': 'NotificationIconRequest',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 13, '10': 'status'},
    {'1': 'pixelFormat', '3': 2, '4': 1, '5': 13, '10': 'pixelFormat'},
    {'1': 'size', '3': 3, '4': 1, '5': 13, '10': 'size'},
  ],
};

/// Descriptor for `NotificationIconRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationIconRequestDescriptor =
    $convert.base64Decode('ChdOb3RpZmljYXRpb25JY29uUmVxdWVzdBIWCgZzdGF0dXMYASABKA1SBnN0YXR1cxIgCgtwaX'
        'hlbEZvcm1hdBgCIAEoDVILcGl4ZWxGb3JtYXQSEgoEc2l6ZRgDIAEoDVIEc2l6ZQ==');

@$core.Deprecated('Use notificationReplyDescriptor instead')
const NotificationReply$json = {
  '1': 'NotificationReply',
  '2': [
    {'1': 'unknown1', '3': 1, '4': 1, '5': 13, '10': 'unknown1'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {'1': 'unknown3', '3': 3, '4': 1, '5': 13, '10': 'unknown3'},
    {'1': 'number', '3': 4, '4': 1, '5': 9, '10': 'number'},
  ],
};

/// Descriptor for `NotificationReply`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationReplyDescriptor =
    $convert.base64Decode('ChFOb3RpZmljYXRpb25SZXBseRIaCgh1bmtub3duMRgBIAEoDVIIdW5rbm93bjESGAoHbWVzc2'
        'FnZRgCIAEoCVIHbWVzc2FnZRIaCgh1bmtub3duMxgDIAEoDVIIdW5rbm93bjMSFgoGbnVtYmVy'
        'GAQgASgJUgZudW1iZXI=');

@$core.Deprecated('Use notificationIconPackageDescriptor instead')
const NotificationIconPackage$json = {
  '1': 'NotificationIconPackage',
  '2': [
    {'1': 'package', '3': 1, '4': 1, '5': 9, '10': 'package'},
  ],
};

/// Descriptor for `NotificationIconPackage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationIconPackageDescriptor =
    $convert.base64Decode('ChdOb3RpZmljYXRpb25JY29uUGFja2FnZRIYCgdwYWNrYWdlGAEgASgJUgdwYWNrYWdl');
