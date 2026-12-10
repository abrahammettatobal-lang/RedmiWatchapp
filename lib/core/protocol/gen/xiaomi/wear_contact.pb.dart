// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_contact.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ContactInfo extends $pb.GeneratedMessage {
  factory ContactInfo({
    $core.String? displayName,
    $core.String? phoneNumber,
  }) {
    final result = ContactInfo._();
    if (displayName != null) result.displayName = displayName;
    if (phoneNumber != null) result.phoneNumber = phoneNumber;
    return result;
  }

  ContactInfo._();

  factory ContactInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactInfo()..mergeFromBuffer(data, registry);
  factory ContactInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ContactInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ContactInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'displayName', protoName: 'displayName')
    ..aOS(2, _omitFieldNames ? '' : 'phoneNumber', protoName: 'phoneNumber')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactInfo copyWith(void Function(ContactInfo) updates) =>
      super.copyWith((message) => updates(message as ContactInfo)) as ContactInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContactInfo() / ContactInfo.new instead')
  static ContactInfo create() => ContactInfo._();
  static $pb.GeneratedMessage $_createMessage() => ContactInfo._();
  @$core.override
  ContactInfo createEmptyInstance() => ContactInfo._();
  @$core.pragma('dart2js:noInline')
  static ContactInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ContactInfo>(ContactInfo.$_createMessage);
  static ContactInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get displayName => $_getSZ(0);
  @$pb.TagNumber(1)
  set displayName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDisplayName() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisplayName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get phoneNumber => $_getSZ(1);
  @$pb.TagNumber(2)
  set phoneNumber($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPhoneNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearPhoneNumber() => $_clearField(2);
}

class ContactList extends $pb.GeneratedMessage {
  factory ContactList({
    $core.Iterable<ContactInfo>? contactInfo,
  }) {
    final result = ContactList._();
    if (contactInfo != null) result.contactInfo.addAll(contactInfo);
    return result;
  }

  ContactList._();

  factory ContactList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactList()..mergeFromBuffer(data, registry);
  factory ContactList.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ContactList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ContactList.$_createMessage)
    ..pPM<ContactInfo>(1, _omitFieldNames ? '' : 'contactInfo',
        protoName: 'contactInfo', subBuilder: ContactInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactList copyWith(void Function(ContactList) updates) =>
      super.copyWith((message) => updates(message as ContactList)) as ContactList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContactList() / ContactList.new instead')
  static ContactList create() => ContactList._();
  static $pb.GeneratedMessage $_createMessage() => ContactList._();
  @$core.override
  ContactList createEmptyInstance() => ContactList._();
  @$core.pragma('dart2js:noInline')
  static ContactList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ContactList>(ContactList.$_createMessage);
  static ContactList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ContactInfo> get contactInfo => $_getList(0);
}

class Phonebook extends $pb.GeneratedMessage {
  factory Phonebook({
    $core.String? requestedPhoneNumber,
    ContactInfo? contactInfo,
    ContactList? contactList,
  }) {
    final result = Phonebook._();
    if (requestedPhoneNumber != null) result.requestedPhoneNumber = requestedPhoneNumber;
    if (contactInfo != null) result.contactInfo = contactInfo;
    if (contactList != null) result.contactList = contactList;
    return result;
  }

  Phonebook._();

  factory Phonebook.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Phonebook()..mergeFromBuffer(data, registry);
  factory Phonebook.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Phonebook()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Phonebook',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Phonebook.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'requestedPhoneNumber', protoName: 'requestedPhoneNumber')
    ..aOM<ContactInfo>(3, _omitFieldNames ? '' : 'contactInfo',
        protoName: 'contactInfo', subBuilder: ContactInfo.$_createMessage)
    ..aOM<ContactList>(4, _omitFieldNames ? '' : 'contactList',
        protoName: 'contactList', subBuilder: ContactList.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Phonebook clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Phonebook copyWith(void Function(Phonebook) updates) =>
      super.copyWith((message) => updates(message as Phonebook)) as Phonebook;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Phonebook() / Phonebook.new instead')
  static Phonebook create() => Phonebook._();
  static $pb.GeneratedMessage $_createMessage() => Phonebook._();
  @$core.override
  Phonebook createEmptyInstance() => Phonebook._();
  @$core.pragma('dart2js:noInline')
  static Phonebook getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Phonebook>(Phonebook.$_createMessage);
  static Phonebook? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get requestedPhoneNumber => $_getSZ(0);
  @$pb.TagNumber(2)
  set requestedPhoneNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasRequestedPhoneNumber() => $_has(0);
  @$pb.TagNumber(2)
  void clearRequestedPhoneNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  ContactInfo get contactInfo => $_getN(1);
  @$pb.TagNumber(3)
  set contactInfo(ContactInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContactInfo() => $_has(1);
  @$pb.TagNumber(3)
  void clearContactInfo() => $_clearField(3);
  @$pb.TagNumber(3)
  ContactInfo ensureContactInfo() => $_ensure(1);

  @$pb.TagNumber(4)
  ContactList get contactList => $_getN(2);
  @$pb.TagNumber(4)
  set contactList(ContactList value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasContactList() => $_has(2);
  @$pb.TagNumber(4)
  void clearContactList() => $_clearField(4);
  @$pb.TagNumber(4)
  ContactList ensureContactList() => $_ensure(2);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
