// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_media.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Music extends $pb.GeneratedMessage {
  factory Music({
    MusicInfo? musicInfo,
    MediaKey? mediaKey,
  }) {
    final result = Music._();
    if (musicInfo != null) result.musicInfo = musicInfo;
    if (mediaKey != null) result.mediaKey = mediaKey;
    return result;
  }

  Music._();

  factory Music.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Music()..mergeFromBuffer(data, registry);
  factory Music.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Music()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Music',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Music.$_createMessage)
    ..aOM<MusicInfo>(1, _omitFieldNames ? '' : 'musicInfo',
        protoName: 'musicInfo', subBuilder: MusicInfo.$_createMessage)
    ..aOM<MediaKey>(2, _omitFieldNames ? '' : 'mediaKey', protoName: 'mediaKey', subBuilder: MediaKey.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Music clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Music copyWith(void Function(Music) updates) => super.copyWith((message) => updates(message as Music)) as Music;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Music() / Music.new instead')
  static Music create() => Music._();
  static $pb.GeneratedMessage $_createMessage() => Music._();
  @$core.override
  Music createEmptyInstance() => Music._();
  @$core.pragma('dart2js:noInline')
  static Music getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Music>(Music.$_createMessage);
  static Music? _defaultInstance;

  /// 18, 1
  @$pb.TagNumber(1)
  MusicInfo get musicInfo => $_getN(0);
  @$pb.TagNumber(1)
  set musicInfo(MusicInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMusicInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearMusicInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  MusicInfo ensureMusicInfo() => $_ensure(0);

  /// 18, 2
  @$pb.TagNumber(2)
  MediaKey get mediaKey => $_getN(1);
  @$pb.TagNumber(2)
  set mediaKey(MediaKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaKey() => $_clearField(2);
  @$pb.TagNumber(2)
  MediaKey ensureMediaKey() => $_ensure(1);
}

class MusicInfo extends $pb.GeneratedMessage {
  factory MusicInfo({
    $core.int? state,
    $core.int? volume,
    $core.String? track,
    $core.String? artist,
    $core.int? position,
    $core.int? duration,
  }) {
    final result = MusicInfo._();
    if (state != null) result.state = state;
    if (volume != null) result.volume = volume;
    if (track != null) result.track = track;
    if (artist != null) result.artist = artist;
    if (position != null) result.position = position;
    if (duration != null) result.duration = duration;
    return result;
  }

  MusicInfo._();

  factory MusicInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MusicInfo()..mergeFromBuffer(data, registry);
  factory MusicInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MusicInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MusicInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: MusicInfo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'state', fieldType: $pb.PbFieldType.QU3)
    ..aI(2, _omitFieldNames ? '' : 'volume', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'track')
    ..aOS(5, _omitFieldNames ? '' : 'artist')
    ..aI(6, _omitFieldNames ? '' : 'position', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'duration', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MusicInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MusicInfo copyWith(void Function(MusicInfo) updates) =>
      super.copyWith((message) => updates(message as MusicInfo)) as MusicInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MusicInfo() / MusicInfo.new instead')
  static MusicInfo create() => MusicInfo._();
  static $pb.GeneratedMessage $_createMessage() => MusicInfo._();
  @$core.override
  MusicInfo createEmptyInstance() => MusicInfo._();
  @$core.pragma('dart2js:noInline')
  static MusicInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MusicInfo>(MusicInfo.$_createMessage);
  static MusicInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get state => $_getIZ(0);
  @$pb.TagNumber(1)
  set state($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get volume => $_getIZ(1);
  @$pb.TagNumber(2)
  set volume($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVolume() => $_has(1);
  @$pb.TagNumber(2)
  void clearVolume() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.String get track => $_getSZ(2);
  @$pb.TagNumber(4)
  set track($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasTrack() => $_has(2);
  @$pb.TagNumber(4)
  void clearTrack() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get artist => $_getSZ(3);
  @$pb.TagNumber(5)
  set artist($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasArtist() => $_has(3);
  @$pb.TagNumber(5)
  void clearArtist() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get position => $_getIZ(4);
  @$pb.TagNumber(6)
  set position($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(6)
  $core.bool hasPosition() => $_has(4);
  @$pb.TagNumber(6)
  void clearPosition() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get duration => $_getIZ(5);
  @$pb.TagNumber(7)
  set duration($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(7)
  $core.bool hasDuration() => $_has(5);
  @$pb.TagNumber(7)
  void clearDuration() => $_clearField(7);
}

class MediaKey extends $pb.GeneratedMessage {
  factory MediaKey({
    $core.int? key,
    $core.int? volume,
  }) {
    final result = MediaKey._();
    if (key != null) result.key = key;
    if (volume != null) result.volume = volume;
    return result;
  }

  MediaKey._();

  factory MediaKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MediaKey()..mergeFromBuffer(data, registry);
  factory MediaKey.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MediaKey()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MediaKey',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: MediaKey.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'key', fieldType: $pb.PbFieldType.QU3)
    ..aI(2, _omitFieldNames ? '' : 'volume', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MediaKey clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MediaKey copyWith(void Function(MediaKey) updates) =>
      super.copyWith((message) => updates(message as MediaKey)) as MediaKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MediaKey() / MediaKey.new instead')
  static MediaKey create() => MediaKey._();
  static $pb.GeneratedMessage $_createMessage() => MediaKey._();
  @$core.override
  MediaKey createEmptyInstance() => MediaKey._();
  @$core.pragma('dart2js:noInline')
  static MediaKey getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MediaKey>(MediaKey.$_createMessage);
  static MediaKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get key => $_getIZ(0);
  @$pb.TagNumber(1)
  set key($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get volume => $_getIZ(1);
  @$pb.TagNumber(2)
  set volume($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVolume() => $_has(1);
  @$pb.TagNumber(2)
  void clearVolume() => $_clearField(2);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
