// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_weather.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Weather extends $pb.GeneratedMessage {
  factory Weather({
    WeatherCurrent? current,
    WeatherForecast? forecast,
    WeatherLocations? locations,
    WeatherLocation? location,
    WeatherPrefs? prefs,
  }) {
    final result = Weather._();
    if (current != null) result.current = current;
    if (forecast != null) result.forecast = forecast;
    if (locations != null) result.locations = locations;
    if (location != null) result.location = location;
    if (prefs != null) result.prefs = prefs;
    return result;
  }

  Weather._();

  factory Weather.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Weather()..mergeFromBuffer(data, registry);
  factory Weather.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Weather()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Weather',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Weather.$_createMessage)
    ..aOM<WeatherCurrent>(1, _omitFieldNames ? '' : 'current', subBuilder: WeatherCurrent.$_createMessage)
    ..aOM<WeatherForecast>(2, _omitFieldNames ? '' : 'forecast', subBuilder: WeatherForecast.$_createMessage)
    ..aOM<WeatherLocations>(4, _omitFieldNames ? '' : 'locations', subBuilder: WeatherLocations.$_createMessage)
    ..aOM<WeatherLocation>(5, _omitFieldNames ? '' : 'location', subBuilder: WeatherLocation.$_createMessage)
    ..aOM<WeatherPrefs>(6, _omitFieldNames ? '' : 'prefs', subBuilder: WeatherPrefs.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Weather clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Weather copyWith(void Function(Weather) updates) =>
      super.copyWith((message) => updates(message as Weather)) as Weather;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Weather() / Weather.new instead')
  static Weather create() => Weather._();
  static $pb.GeneratedMessage $_createMessage() => Weather._();
  @$core.override
  Weather createEmptyInstance() => Weather._();
  @$core.pragma('dart2js:noInline')
  static Weather getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Weather>(Weather.$_createMessage);
  static Weather? _defaultInstance;

  @$pb.TagNumber(1)
  WeatherCurrent get current => $_getN(0);
  @$pb.TagNumber(1)
  set current(WeatherCurrent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrent() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrent() => $_clearField(1);
  @$pb.TagNumber(1)
  WeatherCurrent ensureCurrent() => $_ensure(0);

  @$pb.TagNumber(2)
  WeatherForecast get forecast => $_getN(1);
  @$pb.TagNumber(2)
  set forecast(WeatherForecast value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasForecast() => $_has(1);
  @$pb.TagNumber(2)
  void clearForecast() => $_clearField(2);
  @$pb.TagNumber(2)
  WeatherForecast ensureForecast() => $_ensure(1);

  /// response to 10, 5 (get location list) | payload of 10, 6 (set, update location list) | payload of 10, 8 (remove)
  @$pb.TagNumber(4)
  WeatherLocations get locations => $_getN(2);
  @$pb.TagNumber(4)
  set locations(WeatherLocations value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocations() => $_has(2);
  @$pb.TagNumber(4)
  void clearLocations() => $_clearField(4);
  @$pb.TagNumber(4)
  WeatherLocations ensureLocations() => $_ensure(2);

  /// indication payload of 10, 3 (requested update) | payload of 10, 7 (set current, add to list)
  @$pb.TagNumber(5)
  WeatherLocation get location => $_getN(3);
  @$pb.TagNumber(5)
  set location(WeatherLocation value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLocation() => $_has(3);
  @$pb.TagNumber(5)
  void clearLocation() => $_clearField(5);
  @$pb.TagNumber(5)
  WeatherLocation ensureLocation() => $_ensure(3);

  /// 10, 10
  @$pb.TagNumber(6)
  WeatherPrefs get prefs => $_getN(4);
  @$pb.TagNumber(6)
  set prefs(WeatherPrefs value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPrefs() => $_has(4);
  @$pb.TagNumber(6)
  void clearPrefs() => $_clearField(6);
  @$pb.TagNumber(6)
  WeatherPrefs ensurePrefs() => $_ensure(4);
}

class WeatherCurrent extends $pb.GeneratedMessage {
  factory WeatherCurrent({
    WeatherMetadata? metadata,
    $core.int? weatherCondition,
    WeatherUnitValue? temperature,
    WeatherUnitValue? humidity,
    WeatherUnitValue? wind,
    WeatherUnitValue? uv,
    WeatherUnitValue? aqi,
    WeatherWarnings? warning,
    $core.double? pressure,
  }) {
    final result = WeatherCurrent._();
    if (metadata != null) result.metadata = metadata;
    if (weatherCondition != null) result.weatherCondition = weatherCondition;
    if (temperature != null) result.temperature = temperature;
    if (humidity != null) result.humidity = humidity;
    if (wind != null) result.wind = wind;
    if (uv != null) result.uv = uv;
    if (aqi != null) result.aqi = aqi;
    if (warning != null) result.warning = warning;
    if (pressure != null) result.pressure = pressure;
    return result;
  }

  WeatherCurrent._();

  factory WeatherCurrent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherCurrent()..mergeFromBuffer(data, registry);
  factory WeatherCurrent.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherCurrent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherCurrent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherCurrent.$_createMessage)
    ..aOM<WeatherMetadata>(1, _omitFieldNames ? '' : 'metadata', subBuilder: WeatherMetadata.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'weatherCondition', protoName: 'weatherCondition', fieldType: $pb.PbFieldType.QU3)
    ..aOM<WeatherUnitValue>(3, _omitFieldNames ? '' : 'temperature', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherUnitValue>(4, _omitFieldNames ? '' : 'humidity', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherUnitValue>(5, _omitFieldNames ? '' : 'wind', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherUnitValue>(6, _omitFieldNames ? '' : 'uv', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherUnitValue>(7, _omitFieldNames ? '' : 'aqi', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherWarnings>(8, _omitFieldNames ? '' : 'warning', subBuilder: WeatherWarnings.$_createMessage)
    ..aD(9, _omitFieldNames ? '' : 'pressure', fieldType: $pb.PbFieldType.OF);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherCurrent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherCurrent copyWith(void Function(WeatherCurrent) updates) =>
      super.copyWith((message) => updates(message as WeatherCurrent)) as WeatherCurrent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherCurrent() / WeatherCurrent.new instead')
  static WeatherCurrent create() => WeatherCurrent._();
  static $pb.GeneratedMessage $_createMessage() => WeatherCurrent._();
  @$core.override
  WeatherCurrent createEmptyInstance() => WeatherCurrent._();
  @$core.pragma('dart2js:noInline')
  static WeatherCurrent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherCurrent>(WeatherCurrent.$_createMessage);
  static WeatherCurrent? _defaultInstance;

  @$pb.TagNumber(1)
  WeatherMetadata get metadata => $_getN(0);
  @$pb.TagNumber(1)
  set metadata(WeatherMetadata value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  WeatherMetadata ensureMetadata() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get weatherCondition => $_getIZ(1);
  @$pb.TagNumber(2)
  set weatherCondition($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeatherCondition() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeatherCondition() => $_clearField(2);

  @$pb.TagNumber(3)
  WeatherUnitValue get temperature => $_getN(2);
  @$pb.TagNumber(3)
  set temperature(WeatherUnitValue value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTemperature() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemperature() => $_clearField(3);
  @$pb.TagNumber(3)
  WeatherUnitValue ensureTemperature() => $_ensure(2);

  @$pb.TagNumber(4)
  WeatherUnitValue get humidity => $_getN(3);
  @$pb.TagNumber(4)
  set humidity(WeatherUnitValue value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasHumidity() => $_has(3);
  @$pb.TagNumber(4)
  void clearHumidity() => $_clearField(4);
  @$pb.TagNumber(4)
  WeatherUnitValue ensureHumidity() => $_ensure(3);

  @$pb.TagNumber(5)
  WeatherUnitValue get wind => $_getN(4);
  @$pb.TagNumber(5)
  set wind(WeatherUnitValue value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasWind() => $_has(4);
  @$pb.TagNumber(5)
  void clearWind() => $_clearField(5);
  @$pb.TagNumber(5)
  WeatherUnitValue ensureWind() => $_ensure(4);

  @$pb.TagNumber(6)
  WeatherUnitValue get uv => $_getN(5);
  @$pb.TagNumber(6)
  set uv(WeatherUnitValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasUv() => $_has(5);
  @$pb.TagNumber(6)
  void clearUv() => $_clearField(6);
  @$pb.TagNumber(6)
  WeatherUnitValue ensureUv() => $_ensure(5);

  @$pb.TagNumber(7)
  WeatherUnitValue get aqi => $_getN(6);
  @$pb.TagNumber(7)
  set aqi(WeatherUnitValue value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasAqi() => $_has(6);
  @$pb.TagNumber(7)
  void clearAqi() => $_clearField(7);
  @$pb.TagNumber(7)
  WeatherUnitValue ensureAqi() => $_ensure(6);

  @$pb.TagNumber(8)
  WeatherWarnings get warning => $_getN(7);
  @$pb.TagNumber(8)
  set warning(WeatherWarnings value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasWarning() => $_has(7);
  @$pb.TagNumber(8)
  void clearWarning() => $_clearField(8);
  @$pb.TagNumber(8)
  WeatherWarnings ensureWarning() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.double get pressure => $_getN(8);
  @$pb.TagNumber(9)
  set pressure($core.double value) => $_setFloat(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPressure() => $_has(8);
  @$pb.TagNumber(9)
  void clearPressure() => $_clearField(9);
}

class WeatherMetadata extends $pb.GeneratedMessage {
  factory WeatherMetadata({
    $core.String? publicationTimestamp,
    $core.String? cityName,
    $core.String? locationName,
    $core.String? locationKey,
    $core.bool? isCurrentLocation,
  }) {
    final result = WeatherMetadata._();
    if (publicationTimestamp != null) result.publicationTimestamp = publicationTimestamp;
    if (cityName != null) result.cityName = cityName;
    if (locationName != null) result.locationName = locationName;
    if (locationKey != null) result.locationKey = locationKey;
    if (isCurrentLocation != null) result.isCurrentLocation = isCurrentLocation;
    return result;
  }

  WeatherMetadata._();

  factory WeatherMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherMetadata()..mergeFromBuffer(data, registry);
  factory WeatherMetadata.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherMetadata',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherMetadata.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'publicationTimestamp', protoName: 'publicationTimestamp')
    ..aQS(2, _omitFieldNames ? '' : 'cityName', protoName: 'cityName')
    ..aQS(3, _omitFieldNames ? '' : 'locationName', protoName: 'locationName')
    ..aOS(4, _omitFieldNames ? '' : 'locationKey', protoName: 'locationKey')
    ..aOB(5, _omitFieldNames ? '' : 'isCurrentLocation', protoName: 'isCurrentLocation');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherMetadata copyWith(void Function(WeatherMetadata) updates) =>
      super.copyWith((message) => updates(message as WeatherMetadata)) as WeatherMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherMetadata() / WeatherMetadata.new instead')
  static WeatherMetadata create() => WeatherMetadata._();
  static $pb.GeneratedMessage $_createMessage() => WeatherMetadata._();
  @$core.override
  WeatherMetadata createEmptyInstance() => WeatherMetadata._();
  @$core.pragma('dart2js:noInline')
  static WeatherMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherMetadata>(WeatherMetadata.$_createMessage);
  static WeatherMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get publicationTimestamp => $_getSZ(0);
  @$pb.TagNumber(1)
  set publicationTimestamp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPublicationTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearPublicationTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cityName => $_getSZ(1);
  @$pb.TagNumber(2)
  set cityName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCityName() => $_has(1);
  @$pb.TagNumber(2)
  void clearCityName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get locationName => $_getSZ(2);
  @$pb.TagNumber(3)
  set locationName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLocationName() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocationName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get locationKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set locationKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLocationKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocationKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isCurrentLocation => $_getBF(4);
  @$pb.TagNumber(5)
  set isCurrentLocation($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsCurrentLocation() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsCurrentLocation() => $_clearField(5);
}

class WeatherUnitValue extends $pb.GeneratedMessage {
  factory WeatherUnitValue({
    $core.String? unit,
    $core.int? value,
  }) {
    final result = WeatherUnitValue._();
    if (unit != null) result.unit = unit;
    if (value != null) result.value = value;
    return result;
  }

  WeatherUnitValue._();

  factory WeatherUnitValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherUnitValue()..mergeFromBuffer(data, registry);
  factory WeatherUnitValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherUnitValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherUnitValue',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherUnitValue.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'unit')
    ..aI(2, _omitFieldNames ? '' : 'value', fieldType: $pb.PbFieldType.QS3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherUnitValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherUnitValue copyWith(void Function(WeatherUnitValue) updates) =>
      super.copyWith((message) => updates(message as WeatherUnitValue)) as WeatherUnitValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherUnitValue() / WeatherUnitValue.new instead')
  static WeatherUnitValue create() => WeatherUnitValue._();
  static $pb.GeneratedMessage $_createMessage() => WeatherUnitValue._();
  @$core.override
  WeatherUnitValue createEmptyInstance() => WeatherUnitValue._();
  @$core.pragma('dart2js:noInline')
  static WeatherUnitValue getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherUnitValue>(WeatherUnitValue.$_createMessage);
  static WeatherUnitValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unit => $_getSZ(0);
  @$pb.TagNumber(1)
  set unit($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnit() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnit() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get value => $_getIZ(1);
  @$pb.TagNumber(2)
  set value($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
}

class WeatherWarnings extends $pb.GeneratedMessage {
  factory WeatherWarnings({
    $core.Iterable<WeatherWarning>? warning,
  }) {
    final result = WeatherWarnings._();
    if (warning != null) result.warning.addAll(warning);
    return result;
  }

  WeatherWarnings._();

  factory WeatherWarnings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherWarnings()..mergeFromBuffer(data, registry);
  factory WeatherWarnings.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherWarnings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherWarnings',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherWarnings.$_createMessage)
    ..pPM<WeatherWarning>(1, _omitFieldNames ? '' : 'warning', subBuilder: WeatherWarning.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherWarnings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherWarnings copyWith(void Function(WeatherWarnings) updates) =>
      super.copyWith((message) => updates(message as WeatherWarnings)) as WeatherWarnings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherWarnings() / WeatherWarnings.new instead')
  static WeatherWarnings create() => WeatherWarnings._();
  static $pb.GeneratedMessage $_createMessage() => WeatherWarnings._();
  @$core.override
  WeatherWarnings createEmptyInstance() => WeatherWarnings._();
  @$core.pragma('dart2js:noInline')
  static WeatherWarnings getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherWarnings>(WeatherWarnings.$_createMessage);
  static WeatherWarnings? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WeatherWarning> get warning => $_getList(0);
}

class WeatherWarning extends $pb.GeneratedMessage {
  factory WeatherWarning({
    $core.String? type,
    $core.String? level,
    $core.String? title,
    $core.String? description,
    $core.String? id,
  }) {
    final result = WeatherWarning._();
    if (type != null) result.type = type;
    if (level != null) result.level = level;
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (id != null) result.id = id;
    return result;
  }

  WeatherWarning._();

  factory WeatherWarning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherWarning()..mergeFromBuffer(data, registry);
  factory WeatherWarning.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherWarning()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherWarning',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherWarning.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'type')
    ..aQS(2, _omitFieldNames ? '' : 'level')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(5, _omitFieldNames ? '' : 'id');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherWarning clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherWarning copyWith(void Function(WeatherWarning) updates) =>
      super.copyWith((message) => updates(message as WeatherWarning)) as WeatherWarning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherWarning() / WeatherWarning.new instead')
  static WeatherWarning create() => WeatherWarning._();
  static $pb.GeneratedMessage $_createMessage() => WeatherWarning._();
  @$core.override
  WeatherWarning createEmptyInstance() => WeatherWarning._();
  @$core.pragma('dart2js:noInline')
  static WeatherWarning getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherWarning>(WeatherWarning.$_createMessage);
  static WeatherWarning? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get type => $_getSZ(0);
  @$pb.TagNumber(1)
  set type($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get level => $_getSZ(1);
  @$pb.TagNumber(2)
  set level($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLevel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get id => $_getSZ(4);
  @$pb.TagNumber(5)
  set id($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasId() => $_has(4);
  @$pb.TagNumber(5)
  void clearId() => $_clearField(5);
}

class WeatherLocations extends $pb.GeneratedMessage {
  factory WeatherLocations({
    $core.Iterable<WeatherLocation>? location,
  }) {
    final result = WeatherLocations._();
    if (location != null) result.location.addAll(location);
    return result;
  }

  WeatherLocations._();

  factory WeatherLocations.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherLocations()..mergeFromBuffer(data, registry);
  factory WeatherLocations.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherLocations()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherLocations',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherLocations.$_createMessage)
    ..pPM<WeatherLocation>(1, _omitFieldNames ? '' : 'location', subBuilder: WeatherLocation.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherLocations clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherLocations copyWith(void Function(WeatherLocations) updates) =>
      super.copyWith((message) => updates(message as WeatherLocations)) as WeatherLocations;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherLocations() / WeatherLocations.new instead')
  static WeatherLocations create() => WeatherLocations._();
  static $pb.GeneratedMessage $_createMessage() => WeatherLocations._();
  @$core.override
  WeatherLocations createEmptyInstance() => WeatherLocations._();
  @$core.pragma('dart2js:noInline')
  static WeatherLocations getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherLocations>(WeatherLocations.$_createMessage);
  static WeatherLocations? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WeatherLocation> get location => $_getList(0);
}

class WeatherForecast extends $pb.GeneratedMessage {
  factory WeatherForecast({
    WeatherMetadata? metadata,
    ForecastEntries? entries,
  }) {
    final result = WeatherForecast._();
    if (metadata != null) result.metadata = metadata;
    if (entries != null) result.entries = entries;
    return result;
  }

  WeatherForecast._();

  factory WeatherForecast.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherForecast()..mergeFromBuffer(data, registry);
  factory WeatherForecast.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherForecast()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherForecast',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherForecast.$_createMessage)
    ..aQM<WeatherMetadata>(1, _omitFieldNames ? '' : 'metadata', subBuilder: WeatherMetadata.$_createMessage)
    ..aQM<ForecastEntries>(2, _omitFieldNames ? '' : 'entries', subBuilder: ForecastEntries.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherForecast clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherForecast copyWith(void Function(WeatherForecast) updates) =>
      super.copyWith((message) => updates(message as WeatherForecast)) as WeatherForecast;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherForecast() / WeatherForecast.new instead')
  static WeatherForecast create() => WeatherForecast._();
  static $pb.GeneratedMessage $_createMessage() => WeatherForecast._();
  @$core.override
  WeatherForecast createEmptyInstance() => WeatherForecast._();
  @$core.pragma('dart2js:noInline')
  static WeatherForecast getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherForecast>(WeatherForecast.$_createMessage);
  static WeatherForecast? _defaultInstance;

  @$pb.TagNumber(1)
  WeatherMetadata get metadata => $_getN(0);
  @$pb.TagNumber(1)
  set metadata(WeatherMetadata value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  WeatherMetadata ensureMetadata() => $_ensure(0);

  @$pb.TagNumber(2)
  ForecastEntries get entries => $_getN(1);
  @$pb.TagNumber(2)
  set entries(ForecastEntries value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEntries() => $_has(1);
  @$pb.TagNumber(2)
  void clearEntries() => $_clearField(2);
  @$pb.TagNumber(2)
  ForecastEntries ensureEntries() => $_ensure(1);
}

class ForecastEntries extends $pb.GeneratedMessage {
  factory ForecastEntries({
    $core.Iterable<ForecastEntry>? entry,
  }) {
    final result = ForecastEntries._();
    if (entry != null) result.entry.addAll(entry);
    return result;
  }

  ForecastEntries._();

  factory ForecastEntries.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForecastEntries()..mergeFromBuffer(data, registry);
  factory ForecastEntries.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForecastEntries()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ForecastEntries',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ForecastEntries.$_createMessage)
    ..pPM<ForecastEntry>(1, _omitFieldNames ? '' : 'entry', subBuilder: ForecastEntry.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForecastEntries clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForecastEntries copyWith(void Function(ForecastEntries) updates) =>
      super.copyWith((message) => updates(message as ForecastEntries)) as ForecastEntries;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ForecastEntries() / ForecastEntries.new instead')
  static ForecastEntries create() => ForecastEntries._();
  static $pb.GeneratedMessage $_createMessage() => ForecastEntries._();
  @$core.override
  ForecastEntries createEmptyInstance() => ForecastEntries._();
  @$core.pragma('dart2js:noInline')
  static ForecastEntries getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ForecastEntries>(ForecastEntries.$_createMessage);
  static ForecastEntries? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ForecastEntry> get entry => $_getList(0);
}

class ForecastEntry extends $pb.GeneratedMessage {
  factory ForecastEntry({
    WeatherUnitValue? aqi,
    WeatherRange? conditionRange,
    WeatherRange? temperatureRange,
    $core.String? temperatureSymbol,
    WeatherSunriseSunset? sunriseSunset,
    WeatherUnitValue? wind,
  }) {
    final result = ForecastEntry._();
    if (aqi != null) result.aqi = aqi;
    if (conditionRange != null) result.conditionRange = conditionRange;
    if (temperatureRange != null) result.temperatureRange = temperatureRange;
    if (temperatureSymbol != null) result.temperatureSymbol = temperatureSymbol;
    if (sunriseSunset != null) result.sunriseSunset = sunriseSunset;
    if (wind != null) result.wind = wind;
    return result;
  }

  ForecastEntry._();

  factory ForecastEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForecastEntry()..mergeFromBuffer(data, registry);
  factory ForecastEntry.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForecastEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ForecastEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: ForecastEntry.$_createMessage)
    ..aOM<WeatherUnitValue>(1, _omitFieldNames ? '' : 'aqi', subBuilder: WeatherUnitValue.$_createMessage)
    ..aOM<WeatherRange>(2, _omitFieldNames ? '' : 'conditionRange',
        protoName: 'conditionRange', subBuilder: WeatherRange.$_createMessage)
    ..aOM<WeatherRange>(3, _omitFieldNames ? '' : 'temperatureRange',
        protoName: 'temperatureRange', subBuilder: WeatherRange.$_createMessage)
    ..aOS(4, _omitFieldNames ? '' : 'temperatureSymbol', protoName: 'temperatureSymbol')
    ..aOM<WeatherSunriseSunset>(5, _omitFieldNames ? '' : 'sunriseSunset',
        protoName: 'sunriseSunset', subBuilder: WeatherSunriseSunset.$_createMessage)
    ..aOM<WeatherUnitValue>(6, _omitFieldNames ? '' : 'wind', subBuilder: WeatherUnitValue.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForecastEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForecastEntry copyWith(void Function(ForecastEntry) updates) =>
      super.copyWith((message) => updates(message as ForecastEntry)) as ForecastEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ForecastEntry() / ForecastEntry.new instead')
  static ForecastEntry create() => ForecastEntry._();
  static $pb.GeneratedMessage $_createMessage() => ForecastEntry._();
  @$core.override
  ForecastEntry createEmptyInstance() => ForecastEntry._();
  @$core.pragma('dart2js:noInline')
  static ForecastEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ForecastEntry>(ForecastEntry.$_createMessage);
  static ForecastEntry? _defaultInstance;

  @$pb.TagNumber(1)
  WeatherUnitValue get aqi => $_getN(0);
  @$pb.TagNumber(1)
  set aqi(WeatherUnitValue value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAqi() => $_has(0);
  @$pb.TagNumber(1)
  void clearAqi() => $_clearField(1);
  @$pb.TagNumber(1)
  WeatherUnitValue ensureAqi() => $_ensure(0);

  @$pb.TagNumber(2)
  WeatherRange get conditionRange => $_getN(1);
  @$pb.TagNumber(2)
  set conditionRange(WeatherRange value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConditionRange() => $_has(1);
  @$pb.TagNumber(2)
  void clearConditionRange() => $_clearField(2);
  @$pb.TagNumber(2)
  WeatherRange ensureConditionRange() => $_ensure(1);

  @$pb.TagNumber(3)
  WeatherRange get temperatureRange => $_getN(2);
  @$pb.TagNumber(3)
  set temperatureRange(WeatherRange value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTemperatureRange() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemperatureRange() => $_clearField(3);
  @$pb.TagNumber(3)
  WeatherRange ensureTemperatureRange() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get temperatureSymbol => $_getSZ(3);
  @$pb.TagNumber(4)
  set temperatureSymbol($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTemperatureSymbol() => $_has(3);
  @$pb.TagNumber(4)
  void clearTemperatureSymbol() => $_clearField(4);

  @$pb.TagNumber(5)
  WeatherSunriseSunset get sunriseSunset => $_getN(4);
  @$pb.TagNumber(5)
  set sunriseSunset(WeatherSunriseSunset value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSunriseSunset() => $_has(4);
  @$pb.TagNumber(5)
  void clearSunriseSunset() => $_clearField(5);
  @$pb.TagNumber(5)
  WeatherSunriseSunset ensureSunriseSunset() => $_ensure(4);

  @$pb.TagNumber(6)
  WeatherUnitValue get wind => $_getN(5);
  @$pb.TagNumber(6)
  set wind(WeatherUnitValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasWind() => $_has(5);
  @$pb.TagNumber(6)
  void clearWind() => $_clearField(6);
  @$pb.TagNumber(6)
  WeatherUnitValue ensureWind() => $_ensure(5);
}

class WeatherRange extends $pb.GeneratedMessage {
  factory WeatherRange({
    $core.int? from,
    $core.int? to,
  }) {
    final result = WeatherRange._();
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  WeatherRange._();

  factory WeatherRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherRange()..mergeFromBuffer(data, registry);
  factory WeatherRange.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherRange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherRange',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherRange.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'from', fieldType: $pb.PbFieldType.QS3)
    ..aI(2, _omitFieldNames ? '' : 'to', fieldType: $pb.PbFieldType.QS3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherRange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherRange copyWith(void Function(WeatherRange) updates) =>
      super.copyWith((message) => updates(message as WeatherRange)) as WeatherRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherRange() / WeatherRange.new instead')
  static WeatherRange create() => WeatherRange._();
  static $pb.GeneratedMessage $_createMessage() => WeatherRange._();
  @$core.override
  WeatherRange createEmptyInstance() => WeatherRange._();
  @$core.pragma('dart2js:noInline')
  static WeatherRange getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherRange>(WeatherRange.$_createMessage);
  static WeatherRange? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get from => $_getIZ(0);
  @$pb.TagNumber(1)
  set from($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFrom() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrom() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get to => $_getIZ(1);
  @$pb.TagNumber(2)
  set to($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTo() => $_has(1);
  @$pb.TagNumber(2)
  void clearTo() => $_clearField(2);
}

class WeatherSunriseSunset extends $pb.GeneratedMessage {
  factory WeatherSunriseSunset({
    $core.String? sunrise,
    $core.String? sunset,
  }) {
    final result = WeatherSunriseSunset._();
    if (sunrise != null) result.sunrise = sunrise;
    if (sunset != null) result.sunset = sunset;
    return result;
  }

  WeatherSunriseSunset._();

  factory WeatherSunriseSunset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherSunriseSunset()..mergeFromBuffer(data, registry);
  factory WeatherSunriseSunset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherSunriseSunset()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherSunriseSunset',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherSunriseSunset.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'sunrise')
    ..aQS(2, _omitFieldNames ? '' : 'sunset');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherSunriseSunset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherSunriseSunset copyWith(void Function(WeatherSunriseSunset) updates) =>
      super.copyWith((message) => updates(message as WeatherSunriseSunset)) as WeatherSunriseSunset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherSunriseSunset() / WeatherSunriseSunset.new instead')
  static WeatherSunriseSunset create() => WeatherSunriseSunset._();
  static $pb.GeneratedMessage $_createMessage() => WeatherSunriseSunset._();
  @$core.override
  WeatherSunriseSunset createEmptyInstance() => WeatherSunriseSunset._();
  @$core.pragma('dart2js:noInline')
  static WeatherSunriseSunset getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WeatherSunriseSunset>(WeatherSunriseSunset.$_createMessage);
  static WeatherSunriseSunset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sunrise => $_getSZ(0);
  @$pb.TagNumber(1)
  set sunrise($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSunrise() => $_has(0);
  @$pb.TagNumber(1)
  void clearSunrise() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sunset => $_getSZ(1);
  @$pb.TagNumber(2)
  set sunset($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSunset() => $_has(1);
  @$pb.TagNumber(2)
  void clearSunset() => $_clearField(2);
}

class WeatherLocation extends $pb.GeneratedMessage {
  factory WeatherLocation({
    $core.String? code,
    $core.String? name,
  }) {
    final result = WeatherLocation._();
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    return result;
  }

  WeatherLocation._();

  factory WeatherLocation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherLocation()..mergeFromBuffer(data, registry);
  factory WeatherLocation.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherLocation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherLocation',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherLocation.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'name');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherLocation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherLocation copyWith(void Function(WeatherLocation) updates) =>
      super.copyWith((message) => updates(message as WeatherLocation)) as WeatherLocation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherLocation() / WeatherLocation.new instead')
  static WeatherLocation create() => WeatherLocation._();
  static $pb.GeneratedMessage $_createMessage() => WeatherLocation._();
  @$core.override
  WeatherLocation createEmptyInstance() => WeatherLocation._();
  @$core.pragma('dart2js:noInline')
  static WeatherLocation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherLocation>(WeatherLocation.$_createMessage);
  static WeatherLocation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);
}

class WeatherPrefs extends $pb.GeneratedMessage {
  factory WeatherPrefs({
    $core.int? temperatureScale,
    $core.int? weatherWarningsEnabled,
  }) {
    final result = WeatherPrefs._();
    if (temperatureScale != null) result.temperatureScale = temperatureScale;
    if (weatherWarningsEnabled != null) result.weatherWarningsEnabled = weatherWarningsEnabled;
    return result;
  }

  WeatherPrefs._();

  factory WeatherPrefs.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherPrefs()..mergeFromBuffer(data, registry);
  factory WeatherPrefs.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WeatherPrefs()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WeatherPrefs',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WeatherPrefs.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'temperatureScale', protoName: 'temperatureScale', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'weatherWarningsEnabled',
        protoName: 'weatherWarningsEnabled', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherPrefs clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WeatherPrefs copyWith(void Function(WeatherPrefs) updates) =>
      super.copyWith((message) => updates(message as WeatherPrefs)) as WeatherPrefs;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WeatherPrefs() / WeatherPrefs.new instead')
  static WeatherPrefs create() => WeatherPrefs._();
  static $pb.GeneratedMessage $_createMessage() => WeatherPrefs._();
  @$core.override
  WeatherPrefs createEmptyInstance() => WeatherPrefs._();
  @$core.pragma('dart2js:noInline')
  static WeatherPrefs getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WeatherPrefs>(WeatherPrefs.$_createMessage);
  static WeatherPrefs? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get temperatureScale => $_getIZ(0);
  @$pb.TagNumber(1)
  set temperatureScale($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTemperatureScale() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemperatureScale() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get weatherWarningsEnabled => $_getIZ(1);
  @$pb.TagNumber(2)
  set weatherWarningsEnabled($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeatherWarningsEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeatherWarningsEnabled() => $_clearField(2);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
