// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_contact.proto.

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

@$core.Deprecated('Use contactInfoDescriptor instead')
const ContactInfo$json = {
  '1': 'ContactInfo',
  '2': [
    {'1': 'displayName', '3': 1, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'phoneNumber', '3': 2, '4': 1, '5': 9, '10': 'phoneNumber'},
  ],
};

/// Descriptor for `ContactInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contactInfoDescriptor =
    $convert.base64Decode('CgtDb250YWN0SW5mbxIgCgtkaXNwbGF5TmFtZRgBIAEoCVILZGlzcGxheU5hbWUSIAoLcGhvbm'
        'VOdW1iZXIYAiABKAlSC3Bob25lTnVtYmVy');

@$core.Deprecated('Use contactListDescriptor instead')
const ContactList$json = {
  '1': 'ContactList',
  '2': [
    {'1': 'contactInfo', '3': 1, '4': 3, '5': 11, '6': '.xiaomi.ContactInfo', '10': 'contactInfo'},
  ],
};

/// Descriptor for `ContactList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contactListDescriptor =
    $convert.base64Decode('CgtDb250YWN0TGlzdBI1Cgtjb250YWN0SW5mbxgBIAMoCzITLnhpYW9taS5Db250YWN0SW5mb1'
        'ILY29udGFjdEluZm8=');

@$core.Deprecated('Use phonebookDescriptor instead')
const Phonebook$json = {
  '1': 'Phonebook',
  '2': [
    {'1': 'requestedPhoneNumber', '3': 2, '4': 1, '5': 9, '10': 'requestedPhoneNumber'},
    {'1': 'contactInfo', '3': 3, '4': 1, '5': 11, '6': '.xiaomi.ContactInfo', '10': 'contactInfo'},
    {'1': 'contactList', '3': 4, '4': 1, '5': 11, '6': '.xiaomi.ContactList', '10': 'contactList'},
  ],
};

/// Descriptor for `Phonebook`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List phonebookDescriptor =
    $convert.base64Decode('CglQaG9uZWJvb2sSMgoUcmVxdWVzdGVkUGhvbmVOdW1iZXIYAiABKAlSFHJlcXVlc3RlZFBob2'
        '5lTnVtYmVyEjUKC2NvbnRhY3RJbmZvGAMgASgLMhMueGlhb21pLkNvbnRhY3RJbmZvUgtjb250'
        'YWN0SW5mbxI1Cgtjb250YWN0TGlzdBgEIAEoCzITLnhpYW9taS5Db250YWN0TGlzdFILY29udG'
        'FjdExpc3Q=');
