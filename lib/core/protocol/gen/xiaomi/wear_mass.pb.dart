// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_mass.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Data Upload (watchface, notification icons, firmware)
class DataUpload extends $pb.GeneratedMessage {
  factory DataUpload({
    DataUploadRequest? dataUploadRequest,
    DataUploadAck? dataUploadAck,
  }) {
    final result = DataUpload._();
    if (dataUploadRequest != null) result.dataUploadRequest = dataUploadRequest;
    if (dataUploadAck != null) result.dataUploadAck = dataUploadAck;
    return result;
  }

  DataUpload._();

  factory DataUpload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUpload()..mergeFromBuffer(data, registry);
  factory DataUpload.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUpload()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DataUpload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DataUpload.$_createMessage)
    ..aOM<DataUploadRequest>(1, _omitFieldNames ? '' : 'dataUploadRequest',
        protoName: 'dataUploadRequest', subBuilder: DataUploadRequest.$_createMessage)
    ..aOM<DataUploadAck>(2, _omitFieldNames ? '' : 'dataUploadAck',
        protoName: 'dataUploadAck', subBuilder: DataUploadAck.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUpload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUpload copyWith(void Function(DataUpload) updates) =>
      super.copyWith((message) => updates(message as DataUpload)) as DataUpload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DataUpload() / DataUpload.new instead')
  static DataUpload create() => DataUpload._();
  static $pb.GeneratedMessage $_createMessage() => DataUpload._();
  @$core.override
  DataUpload createEmptyInstance() => DataUpload._();
  @$core.pragma('dart2js:noInline')
  static DataUpload getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DataUpload>(DataUpload.$_createMessage);
  static DataUpload? _defaultInstance;

  /// 22, 0
  @$pb.TagNumber(1)
  DataUploadRequest get dataUploadRequest => $_getN(0);
  @$pb.TagNumber(1)
  set dataUploadRequest(DataUploadRequest value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDataUploadRequest() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataUploadRequest() => $_clearField(1);
  @$pb.TagNumber(1)
  DataUploadRequest ensureDataUploadRequest() => $_ensure(0);

  @$pb.TagNumber(2)
  DataUploadAck get dataUploadAck => $_getN(1);
  @$pb.TagNumber(2)
  set dataUploadAck(DataUploadAck value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDataUploadAck() => $_has(1);
  @$pb.TagNumber(2)
  void clearDataUploadAck() => $_clearField(2);
  @$pb.TagNumber(2)
  DataUploadAck ensureDataUploadAck() => $_ensure(1);
}

class DataUploadRequest extends $pb.GeneratedMessage {
  factory DataUploadRequest({
    $core.int? type,
    $core.List<$core.int>? md5sum,
    $core.int? size,
  }) {
    final result = DataUploadRequest._();
    if (type != null) result.type = type;
    if (md5sum != null) result.md5sum = md5sum;
    if (size != null) result.size = size;
    return result;
  }

  DataUploadRequest._();

  factory DataUploadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUploadRequest()..mergeFromBuffer(data, registry);
  factory DataUploadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUploadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DataUploadRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DataUploadRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'md5sum', $pb.PbFieldType.OY)
    ..aI(3, _omitFieldNames ? '' : 'size', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUploadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUploadRequest copyWith(void Function(DataUploadRequest) updates) =>
      super.copyWith((message) => updates(message as DataUploadRequest)) as DataUploadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DataUploadRequest() / DataUploadRequest.new instead')
  static DataUploadRequest create() => DataUploadRequest._();
  static $pb.GeneratedMessage $_createMessage() => DataUploadRequest._();
  @$core.override
  DataUploadRequest createEmptyInstance() => DataUploadRequest._();
  @$core.pragma('dart2js:noInline')
  static DataUploadRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DataUploadRequest>(DataUploadRequest.$_createMessage);
  static DataUploadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get type => $_getIZ(0);
  @$pb.TagNumber(1)
  set type($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get md5sum => $_getN(1);
  @$pb.TagNumber(2)
  set md5sum($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMd5sum() => $_has(1);
  @$pb.TagNumber(2)
  void clearMd5sum() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get size => $_getIZ(2);
  @$pb.TagNumber(3)
  set size($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);
}

class DataUploadAck extends $pb.GeneratedMessage {
  factory DataUploadAck({
    $core.List<$core.int>? md5sum,
    $core.int? errno,
    $core.int? resumePosition,
    $core.int? chunkSize,
  }) {
    final result = DataUploadAck._();
    if (md5sum != null) result.md5sum = md5sum;
    if (errno != null) result.errno = errno;
    if (resumePosition != null) result.resumePosition = resumePosition;
    if (chunkSize != null) result.chunkSize = chunkSize;
    return result;
  }

  DataUploadAck._();

  factory DataUploadAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUploadAck()..mergeFromBuffer(data, registry);
  factory DataUploadAck.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataUploadAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DataUploadAck',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DataUploadAck.$_createMessage)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'md5sum', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'errno', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'resumePosition', protoName: 'resumePosition', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'chunkSize', protoName: 'chunkSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUploadAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataUploadAck copyWith(void Function(DataUploadAck) updates) =>
      super.copyWith((message) => updates(message as DataUploadAck)) as DataUploadAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DataUploadAck() / DataUploadAck.new instead')
  static DataUploadAck create() => DataUploadAck._();
  static $pb.GeneratedMessage $_createMessage() => DataUploadAck._();
  @$core.override
  DataUploadAck createEmptyInstance() => DataUploadAck._();
  @$core.pragma('dart2js:noInline')
  static DataUploadAck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DataUploadAck>(DataUploadAck.$_createMessage);
  static DataUploadAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get md5sum => $_getN(0);
  @$pb.TagNumber(1)
  set md5sum($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMd5sum() => $_has(0);
  @$pb.TagNumber(1)
  void clearMd5sum() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get errno => $_getIZ(1);
  @$pb.TagNumber(2)
  set errno($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasErrno() => $_has(1);
  @$pb.TagNumber(2)
  void clearErrno() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.int get resumePosition => $_getIZ(2);
  @$pb.TagNumber(4)
  set resumePosition($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(4)
  $core.bool hasResumePosition() => $_has(2);
  @$pb.TagNumber(4)
  void clearResumePosition() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get chunkSize => $_getIZ(3);
  @$pb.TagNumber(5)
  set chunkSize($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasChunkSize() => $_has(3);
  @$pb.TagNumber(5)
  void clearChunkSize() => $_clearField(5);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
