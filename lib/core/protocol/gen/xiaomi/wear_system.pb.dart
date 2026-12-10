// This is a generated file - do not edit.
//
// Generated from xiaomi/wear_system.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'wear_common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'wear_system.pbenum.dart';

class System extends $pb.GeneratedMessage {
  factory System({
    Power? power,
    DeviceInfo? deviceInfo,
    Clock? clock,
    $core.int? findDevice,
    RaiseToWake? raiseToWake,
    SimpleWidgets? simpleWidgets,
    DisplayItems? displayItems,
    DoNotDisturb? dndStatus,
    WorkoutTypes? workoutTypes,
    Camera? camera,
    FirmwareInstallRequest? firmwareInstallRequest,
    FirmwareInstallResponse? firmwareInstallResponse,
    Password? password,
    Language? language,
    WidgetScreens? widgetScreens,
    WidgetParts? widgetParts,
    MiscSettingGet? miscSettingGet,
    MiscSettingSet? miscSettingSet,
    PhoneSilentModeGet? phoneSilentModeGet,
    PhoneSilentModeSet? phoneSilentModeSet,
    VibrationPatterns? vibrationPatterns,
    VibrationNotificationType? vibrationSetPreset,
    CustomVibrationPattern? vibrationPatternCreate,
    VibrationTest? vibrationTestCustom,
    VibrationRemove? vibrationRemove,
    VibrationPatternAck? vibrationPatternAck,
    BasicDeviceState? basicDeviceState,
    DeviceState? deviceState,
  }) {
    final result = System._();
    if (power != null) result.power = power;
    if (deviceInfo != null) result.deviceInfo = deviceInfo;
    if (clock != null) result.clock = clock;
    if (findDevice != null) result.findDevice = findDevice;
    if (raiseToWake != null) result.raiseToWake = raiseToWake;
    if (simpleWidgets != null) result.simpleWidgets = simpleWidgets;
    if (displayItems != null) result.displayItems = displayItems;
    if (dndStatus != null) result.dndStatus = dndStatus;
    if (workoutTypes != null) result.workoutTypes = workoutTypes;
    if (camera != null) result.camera = camera;
    if (firmwareInstallRequest != null) result.firmwareInstallRequest = firmwareInstallRequest;
    if (firmwareInstallResponse != null) result.firmwareInstallResponse = firmwareInstallResponse;
    if (password != null) result.password = password;
    if (language != null) result.language = language;
    if (widgetScreens != null) result.widgetScreens = widgetScreens;
    if (widgetParts != null) result.widgetParts = widgetParts;
    if (miscSettingGet != null) result.miscSettingGet = miscSettingGet;
    if (miscSettingSet != null) result.miscSettingSet = miscSettingSet;
    if (phoneSilentModeGet != null) result.phoneSilentModeGet = phoneSilentModeGet;
    if (phoneSilentModeSet != null) result.phoneSilentModeSet = phoneSilentModeSet;
    if (vibrationPatterns != null) result.vibrationPatterns = vibrationPatterns;
    if (vibrationSetPreset != null) result.vibrationSetPreset = vibrationSetPreset;
    if (vibrationPatternCreate != null) result.vibrationPatternCreate = vibrationPatternCreate;
    if (vibrationTestCustom != null) result.vibrationTestCustom = vibrationTestCustom;
    if (vibrationRemove != null) result.vibrationRemove = vibrationRemove;
    if (vibrationPatternAck != null) result.vibrationPatternAck = vibrationPatternAck;
    if (basicDeviceState != null) result.basicDeviceState = basicDeviceState;
    if (deviceState != null) result.deviceState = deviceState;
    return result;
  }

  System._();

  factory System.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      System()..mergeFromBuffer(data, registry);
  factory System.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      System()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'System',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: System.$_createMessage)
    ..aOM<Power>(2, _omitFieldNames ? '' : 'power', subBuilder: Power.$_createMessage)
    ..aOM<DeviceInfo>(3, _omitFieldNames ? '' : 'deviceInfo',
        protoName: 'deviceInfo', subBuilder: DeviceInfo.$_createMessage)
    ..aOM<Clock>(4, _omitFieldNames ? '' : 'clock', subBuilder: Clock.$_createMessage)
    ..aI(5, _omitFieldNames ? '' : 'findDevice', protoName: 'findDevice', fieldType: $pb.PbFieldType.OU3)
    ..aOM<RaiseToWake>(7, _omitFieldNames ? '' : 'raiseToWake',
        protoName: 'raiseToWake', subBuilder: RaiseToWake.$_createMessage)
    ..aOM<SimpleWidgets>(9, _omitFieldNames ? '' : 'simpleWidgets',
        protoName: 'simpleWidgets', subBuilder: SimpleWidgets.$_createMessage)
    ..aOM<DisplayItems>(10, _omitFieldNames ? '' : 'displayItems',
        protoName: 'displayItems', subBuilder: DisplayItems.$_createMessage)
    ..aOM<DoNotDisturb>(11, _omitFieldNames ? '' : 'dndStatus',
        protoName: 'dndStatus', subBuilder: DoNotDisturb.$_createMessage)
    ..aOM<WorkoutTypes>(14, _omitFieldNames ? '' : 'workoutTypes',
        protoName: 'workoutTypes', subBuilder: WorkoutTypes.$_createMessage)
    ..aOM<Camera>(15, _omitFieldNames ? '' : 'camera', subBuilder: Camera.$_createMessage)
    ..aOM<FirmwareInstallRequest>(16, _omitFieldNames ? '' : 'firmwareInstallRequest',
        protoName: 'firmwareInstallRequest', subBuilder: FirmwareInstallRequest.$_createMessage)
    ..aOM<FirmwareInstallResponse>(17, _omitFieldNames ? '' : 'firmwareInstallResponse',
        protoName: 'firmwareInstallResponse', subBuilder: FirmwareInstallResponse.$_createMessage)
    ..aOM<Password>(19, _omitFieldNames ? '' : 'password', subBuilder: Password.$_createMessage)
    ..aOM<Language>(20, _omitFieldNames ? '' : 'language', subBuilder: Language.$_createMessage)
    ..aOM<WidgetScreens>(28, _omitFieldNames ? '' : 'widgetScreens',
        protoName: 'widgetScreens', subBuilder: WidgetScreens.$_createMessage)
    ..aOM<WidgetParts>(29, _omitFieldNames ? '' : 'widgetParts',
        protoName: 'widgetParts', subBuilder: WidgetParts.$_createMessage)
    ..aOM<MiscSettingGet>(34, _omitFieldNames ? '' : 'miscSettingGet',
        protoName: 'miscSettingGet', subBuilder: MiscSettingGet.$_createMessage)
    ..aOM<MiscSettingSet>(35, _omitFieldNames ? '' : 'miscSettingSet',
        protoName: 'miscSettingSet', subBuilder: MiscSettingSet.$_createMessage)
    ..aOM<PhoneSilentModeGet>(36, _omitFieldNames ? '' : 'phoneSilentModeGet',
        protoName: 'phoneSilentModeGet', subBuilder: PhoneSilentModeGet.$_createMessage)
    ..aOM<PhoneSilentModeSet>(37, _omitFieldNames ? '' : 'phoneSilentModeSet',
        protoName: 'phoneSilentModeSet', subBuilder: PhoneSilentModeSet.$_createMessage)
    ..aOM<VibrationPatterns>(38, _omitFieldNames ? '' : 'vibrationPatterns',
        protoName: 'vibrationPatterns', subBuilder: VibrationPatterns.$_createMessage)
    ..aOM<VibrationNotificationType>(39, _omitFieldNames ? '' : 'vibrationSetPreset',
        protoName: 'vibrationSetPreset', subBuilder: VibrationNotificationType.$_createMessage)
    ..aOM<CustomVibrationPattern>(40, _omitFieldNames ? '' : 'vibrationPatternCreate',
        protoName: 'vibrationPatternCreate', subBuilder: CustomVibrationPattern.$_createMessage)
    ..aOM<VibrationTest>(41, _omitFieldNames ? '' : 'vibrationTestCustom',
        protoName: 'vibrationTestCustom', subBuilder: VibrationTest.$_createMessage)
    ..aOM<VibrationRemove>(42, _omitFieldNames ? '' : 'vibrationRemove',
        protoName: 'vibrationRemove', subBuilder: VibrationRemove.$_createMessage)
    ..aOM<VibrationPatternAck>(43, _omitFieldNames ? '' : 'vibrationPatternAck',
        protoName: 'vibrationPatternAck', subBuilder: VibrationPatternAck.$_createMessage)
    ..aOM<BasicDeviceState>(48, _omitFieldNames ? '' : 'basicDeviceState',
        protoName: 'basicDeviceState', subBuilder: BasicDeviceState.$_createMessage)
    ..aOM<DeviceState>(49, _omitFieldNames ? '' : 'deviceState',
        protoName: 'deviceState', subBuilder: DeviceState.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  System clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  System copyWith(void Function(System) updates) => super.copyWith((message) => updates(message as System)) as System;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use System() / System.new instead')
  static System create() => System._();
  static $pb.GeneratedMessage $_createMessage() => System._();
  @$core.override
  System createEmptyInstance() => System._();
  @$core.pragma('dart2js:noInline')
  static System getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<System>(System.$_createMessage);
  static System? _defaultInstance;

  /// 2, 1
  @$pb.TagNumber(2)
  Power get power => $_getN(0);
  @$pb.TagNumber(2)
  set power(Power value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPower() => $_has(0);
  @$pb.TagNumber(2)
  void clearPower() => $_clearField(2);
  @$pb.TagNumber(2)
  Power ensurePower() => $_ensure(0);

  /// 2, 2
  @$pb.TagNumber(3)
  DeviceInfo get deviceInfo => $_getN(1);
  @$pb.TagNumber(3)
  set deviceInfo(DeviceInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceInfo() => $_has(1);
  @$pb.TagNumber(3)
  void clearDeviceInfo() => $_clearField(3);
  @$pb.TagNumber(3)
  DeviceInfo ensureDeviceInfo() => $_ensure(1);

  /// 2, 3
  @$pb.TagNumber(4)
  Clock get clock => $_getN(2);
  @$pb.TagNumber(4)
  set clock(Clock value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasClock() => $_has(2);
  @$pb.TagNumber(4)
  void clearClock() => $_clearField(4);
  @$pb.TagNumber(4)
  Clock ensureClock() => $_ensure(2);

  /// 2, 18
  @$pb.TagNumber(5)
  $core.int get findDevice => $_getIZ(3);
  @$pb.TagNumber(5)
  set findDevice($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasFindDevice() => $_has(3);
  @$pb.TagNumber(5)
  void clearFindDevice() => $_clearField(5);

  /// 2, 24 get | 2, 25 set
  @$pb.TagNumber(7)
  RaiseToWake get raiseToWake => $_getN(4);
  @$pb.TagNumber(7)
  set raiseToWake(RaiseToWake value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRaiseToWake() => $_has(4);
  @$pb.TagNumber(7)
  void clearRaiseToWake() => $_clearField(7);
  @$pb.TagNumber(7)
  RaiseToWake ensureRaiseToWake() => $_ensure(4);

  /// 2, 28 get | 2, 27 set
  @$pb.TagNumber(9)
  SimpleWidgets get simpleWidgets => $_getN(5);
  @$pb.TagNumber(9)
  set simpleWidgets(SimpleWidgets value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSimpleWidgets() => $_has(5);
  @$pb.TagNumber(9)
  void clearSimpleWidgets() => $_clearField(9);
  @$pb.TagNumber(9)
  SimpleWidgets ensureSimpleWidgets() => $_ensure(5);

  /// 2, 29 get | 2, 39 set
  @$pb.TagNumber(10)
  DisplayItems get displayItems => $_getN(6);
  @$pb.TagNumber(10)
  set displayItems(DisplayItems value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasDisplayItems() => $_has(6);
  @$pb.TagNumber(10)
  void clearDisplayItems() => $_clearField(10);
  @$pb.TagNumber(10)
  DisplayItems ensureDisplayItems() => $_ensure(6);

  /// 2, 34
  @$pb.TagNumber(11)
  DoNotDisturb get dndStatus => $_getN(7);
  @$pb.TagNumber(11)
  set dndStatus(DoNotDisturb value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasDndStatus() => $_has(7);
  @$pb.TagNumber(11)
  void clearDndStatus() => $_clearField(11);
  @$pb.TagNumber(11)
  DoNotDisturb ensureDndStatus() => $_ensure(7);

  /// 2, 39
  @$pb.TagNumber(14)
  WorkoutTypes get workoutTypes => $_getN(8);
  @$pb.TagNumber(14)
  set workoutTypes(WorkoutTypes value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasWorkoutTypes() => $_has(8);
  @$pb.TagNumber(14)
  void clearWorkoutTypes() => $_clearField(14);
  @$pb.TagNumber(14)
  WorkoutTypes ensureWorkoutTypes() => $_ensure(8);

  /// 2, 7 get | 2, 8 set
  @$pb.TagNumber(15)
  Camera get camera => $_getN(9);
  @$pb.TagNumber(15)
  set camera(Camera value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasCamera() => $_has(9);
  @$pb.TagNumber(15)
  void clearCamera() => $_clearField(15);
  @$pb.TagNumber(15)
  Camera ensureCamera() => $_ensure(9);

  /// 2, 5
  @$pb.TagNumber(16)
  FirmwareInstallRequest get firmwareInstallRequest => $_getN(10);
  @$pb.TagNumber(16)
  set firmwareInstallRequest(FirmwareInstallRequest value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasFirmwareInstallRequest() => $_has(10);
  @$pb.TagNumber(16)
  void clearFirmwareInstallRequest() => $_clearField(16);
  @$pb.TagNumber(16)
  FirmwareInstallRequest ensureFirmwareInstallRequest() => $_ensure(10);

  @$pb.TagNumber(17)
  FirmwareInstallResponse get firmwareInstallResponse => $_getN(11);
  @$pb.TagNumber(17)
  set firmwareInstallResponse(FirmwareInstallResponse value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasFirmwareInstallResponse() => $_has(11);
  @$pb.TagNumber(17)
  void clearFirmwareInstallResponse() => $_clearField(17);
  @$pb.TagNumber(17)
  FirmwareInstallResponse ensureFirmwareInstallResponse() => $_ensure(11);

  /// 2, 9 get | 2, 21 set
  @$pb.TagNumber(19)
  Password get password => $_getN(12);
  @$pb.TagNumber(19)
  set password(Password value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasPassword() => $_has(12);
  @$pb.TagNumber(19)
  void clearPassword() => $_clearField(19);
  @$pb.TagNumber(19)
  Password ensurePassword() => $_ensure(12);

  /// 2, 6
  @$pb.TagNumber(20)
  Language get language => $_getN(13);
  @$pb.TagNumber(20)
  set language(Language value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasLanguage() => $_has(13);
  @$pb.TagNumber(20)
  void clearLanguage() => $_clearField(20);
  @$pb.TagNumber(20)
  Language ensureLanguage() => $_ensure(13);

  /// 2, 51 get | 2, 52 create
  @$pb.TagNumber(28)
  WidgetScreens get widgetScreens => $_getN(14);
  @$pb.TagNumber(28)
  set widgetScreens(WidgetScreens value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasWidgetScreens() => $_has(14);
  @$pb.TagNumber(28)
  void clearWidgetScreens() => $_clearField(28);
  @$pb.TagNumber(28)
  WidgetScreens ensureWidgetScreens() => $_ensure(14);

  /// 2, 53
  @$pb.TagNumber(29)
  WidgetParts get widgetParts => $_getN(15);
  @$pb.TagNumber(29)
  set widgetParts(WidgetParts value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasWidgetParts() => $_has(15);
  @$pb.TagNumber(29)
  void clearWidgetParts() => $_clearField(29);
  @$pb.TagNumber(29)
  WidgetParts ensureWidgetParts() => $_ensure(15);

  /// 2, 14
  @$pb.TagNumber(34)
  MiscSettingGet get miscSettingGet => $_getN(16);
  @$pb.TagNumber(34)
  set miscSettingGet(MiscSettingGet value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasMiscSettingGet() => $_has(16);
  @$pb.TagNumber(34)
  void clearMiscSettingGet() => $_clearField(34);
  @$pb.TagNumber(34)
  MiscSettingGet ensureMiscSettingGet() => $_ensure(16);

  /// 2, 15
  @$pb.TagNumber(35)
  MiscSettingSet get miscSettingSet => $_getN(17);
  @$pb.TagNumber(35)
  set miscSettingSet(MiscSettingSet value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasMiscSettingSet() => $_has(17);
  @$pb.TagNumber(35)
  void clearMiscSettingSet() => $_clearField(35);
  @$pb.TagNumber(35)
  MiscSettingSet ensureMiscSettingSet() => $_ensure(17);

  /// 2, 43
  @$pb.TagNumber(36)
  PhoneSilentModeGet get phoneSilentModeGet => $_getN(18);
  @$pb.TagNumber(36)
  set phoneSilentModeGet(PhoneSilentModeGet value) => $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasPhoneSilentModeGet() => $_has(18);
  @$pb.TagNumber(36)
  void clearPhoneSilentModeGet() => $_clearField(36);
  @$pb.TagNumber(36)
  PhoneSilentModeGet ensurePhoneSilentModeGet() => $_ensure(18);

  /// 2, 44 returning to watch, 2, 45 setting from watch
  @$pb.TagNumber(37)
  PhoneSilentModeSet get phoneSilentModeSet => $_getN(19);
  @$pb.TagNumber(37)
  set phoneSilentModeSet(PhoneSilentModeSet value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasPhoneSilentModeSet() => $_has(19);
  @$pb.TagNumber(37)
  void clearPhoneSilentModeSet() => $_clearField(37);
  @$pb.TagNumber(37)
  PhoneSilentModeSet ensurePhoneSilentModeSet() => $_ensure(19);

  /// 2, 46
  @$pb.TagNumber(38)
  VibrationPatterns get vibrationPatterns => $_getN(20);
  @$pb.TagNumber(38)
  set vibrationPatterns(VibrationPatterns value) => $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasVibrationPatterns() => $_has(20);
  @$pb.TagNumber(38)
  void clearVibrationPatterns() => $_clearField(38);
  @$pb.TagNumber(38)
  VibrationPatterns ensureVibrationPatterns() => $_ensure(20);

  /// 2, 47
  @$pb.TagNumber(39)
  VibrationNotificationType get vibrationSetPreset => $_getN(21);
  @$pb.TagNumber(39)
  set vibrationSetPreset(VibrationNotificationType value) => $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasVibrationSetPreset() => $_has(21);
  @$pb.TagNumber(39)
  void clearVibrationSetPreset() => $_clearField(39);
  @$pb.TagNumber(39)
  VibrationNotificationType ensureVibrationSetPreset() => $_ensure(21);

  /// 2, 58
  @$pb.TagNumber(40)
  CustomVibrationPattern get vibrationPatternCreate => $_getN(22);
  @$pb.TagNumber(40)
  set vibrationPatternCreate(CustomVibrationPattern value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasVibrationPatternCreate() => $_has(22);
  @$pb.TagNumber(40)
  void clearVibrationPatternCreate() => $_clearField(40);
  @$pb.TagNumber(40)
  CustomVibrationPattern ensureVibrationPatternCreate() => $_ensure(22);

  /// 2, 59
  @$pb.TagNumber(41)
  VibrationTest get vibrationTestCustom => $_getN(23);
  @$pb.TagNumber(41)
  set vibrationTestCustom(VibrationTest value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasVibrationTestCustom() => $_has(23);
  @$pb.TagNumber(41)
  void clearVibrationTestCustom() => $_clearField(41);
  @$pb.TagNumber(41)
  VibrationTest ensureVibrationTestCustom() => $_ensure(23);

  /// 2, 61 - reference Vibrator.Removal (delete stored patterns by id)
  @$pb.TagNumber(42)
  VibrationRemove get vibrationRemove => $_getN(24);
  @$pb.TagNumber(42)
  set vibrationRemove(VibrationRemove value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasVibrationRemove() => $_has(24);
  @$pb.TagNumber(42)
  void clearVibrationRemove() => $_clearField(42);
  @$pb.TagNumber(42)
  VibrationRemove ensureVibrationRemove() => $_ensure(24);

  /// 2, 47 - reference VibratorError (response code)
  @$pb.TagNumber(43)
  VibrationPatternAck get vibrationPatternAck => $_getN(25);
  @$pb.TagNumber(43)
  set vibrationPatternAck(VibrationPatternAck value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasVibrationPatternAck() => $_has(25);
  @$pb.TagNumber(43)
  void clearVibrationPatternAck() => $_clearField(43);
  @$pb.TagNumber(43)
  VibrationPatternAck ensureVibrationPatternAck() => $_ensure(25);

  /// 2, 78
  @$pb.TagNumber(48)
  BasicDeviceState get basicDeviceState => $_getN(26);
  @$pb.TagNumber(48)
  set basicDeviceState(BasicDeviceState value) => $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasBasicDeviceState() => $_has(26);
  @$pb.TagNumber(48)
  void clearBasicDeviceState() => $_clearField(48);
  @$pb.TagNumber(48)
  BasicDeviceState ensureBasicDeviceState() => $_ensure(26);

  /// 2, 79
  @$pb.TagNumber(49)
  DeviceState get deviceState => $_getN(27);
  @$pb.TagNumber(49)
  set deviceState(DeviceState value) => $_setField(49, value);
  @$pb.TagNumber(49)
  $core.bool hasDeviceState() => $_has(27);
  @$pb.TagNumber(49)
  void clearDeviceState() => $_clearField(49);
  @$pb.TagNumber(49)
  DeviceState ensureDeviceState() => $_ensure(27);
}

class Power extends $pb.GeneratedMessage {
  factory Power({
    Battery? battery,
  }) {
    final result = Power._();
    if (battery != null) result.battery = battery;
    return result;
  }

  Power._();

  factory Power.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Power()..mergeFromBuffer(data, registry);
  factory Power.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Power()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Power',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Power.$_createMessage)
    ..aOM<Battery>(1, _omitFieldNames ? '' : 'battery', subBuilder: Battery.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Power clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Power copyWith(void Function(Power) updates) => super.copyWith((message) => updates(message as Power)) as Power;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Power() / Power.new instead')
  static Power create() => Power._();
  static $pb.GeneratedMessage $_createMessage() => Power._();
  @$core.override
  Power createEmptyInstance() => Power._();
  @$core.pragma('dart2js:noInline')
  static Power getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Power>(Power.$_createMessage);
  static Power? _defaultInstance;

  @$pb.TagNumber(1)
  Battery get battery => $_getN(0);
  @$pb.TagNumber(1)
  set battery(Battery value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBattery() => $_has(0);
  @$pb.TagNumber(1)
  void clearBattery() => $_clearField(1);
  @$pb.TagNumber(1)
  Battery ensureBattery() => $_ensure(0);
}

class Battery extends $pb.GeneratedMessage {
  factory Battery({
    $core.int? level,
    $core.int? state,
    LastCharge? lastCharge,
  }) {
    final result = Battery._();
    if (level != null) result.level = level;
    if (state != null) result.state = state;
    if (lastCharge != null) result.lastCharge = lastCharge;
    return result;
  }

  Battery._();

  factory Battery.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Battery()..mergeFromBuffer(data, registry);
  factory Battery.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Battery()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Battery',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Battery.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'level', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'state', fieldType: $pb.PbFieldType.OU3)
    ..aOM<LastCharge>(3, _omitFieldNames ? '' : 'lastCharge',
        protoName: 'lastCharge', subBuilder: LastCharge.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Battery clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Battery copyWith(void Function(Battery) updates) =>
      super.copyWith((message) => updates(message as Battery)) as Battery;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Battery() / Battery.new instead')
  static Battery create() => Battery._();
  static $pb.GeneratedMessage $_createMessage() => Battery._();
  @$core.override
  Battery createEmptyInstance() => Battery._();
  @$core.pragma('dart2js:noInline')
  static Battery getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Battery>(Battery.$_createMessage);
  static Battery? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get level => $_getIZ(0);
  @$pb.TagNumber(1)
  set level($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLevel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLevel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get state => $_getIZ(1);
  @$pb.TagNumber(2)
  set state($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  LastCharge get lastCharge => $_getN(2);
  @$pb.TagNumber(3)
  set lastCharge(LastCharge value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLastCharge() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastCharge() => $_clearField(3);
  @$pb.TagNumber(3)
  LastCharge ensureLastCharge() => $_ensure(2);
}

class LastCharge extends $pb.GeneratedMessage {
  factory LastCharge({
    $core.int? state,
    $core.int? timestampSeconds,
  }) {
    final result = LastCharge._();
    if (state != null) result.state = state;
    if (timestampSeconds != null) result.timestampSeconds = timestampSeconds;
    return result;
  }

  LastCharge._();

  factory LastCharge.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LastCharge()..mergeFromBuffer(data, registry);
  factory LastCharge.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LastCharge()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LastCharge',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: LastCharge.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'state', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'timestampSeconds', protoName: 'timestampSeconds', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LastCharge clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LastCharge copyWith(void Function(LastCharge) updates) =>
      super.copyWith((message) => updates(message as LastCharge)) as LastCharge;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LastCharge() / LastCharge.new instead')
  static LastCharge create() => LastCharge._();
  static $pb.GeneratedMessage $_createMessage() => LastCharge._();
  @$core.override
  LastCharge createEmptyInstance() => LastCharge._();
  @$core.pragma('dart2js:noInline')
  static LastCharge getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LastCharge>(LastCharge.$_createMessage);
  static LastCharge? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get state => $_getIZ(0);
  @$pb.TagNumber(1)
  set state($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get timestampSeconds => $_getIZ(1);
  @$pb.TagNumber(2)
  set timestampSeconds($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestampSeconds() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestampSeconds() => $_clearField(2);
}

class DeviceInfo extends $pb.GeneratedMessage {
  factory DeviceInfo({
    $core.String? serialNumber,
    $core.String? firmware,
    $core.String? unknown3,
    $core.String? model,
  }) {
    final result = DeviceInfo._();
    if (serialNumber != null) result.serialNumber = serialNumber;
    if (firmware != null) result.firmware = firmware;
    if (unknown3 != null) result.unknown3 = unknown3;
    if (model != null) result.model = model;
    return result;
  }

  DeviceInfo._();

  factory DeviceInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceInfo()..mergeFromBuffer(data, registry);
  factory DeviceInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DeviceInfo.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'serialNumber', protoName: 'serialNumber')
    ..aQS(2, _omitFieldNames ? '' : 'firmware')
    ..aOS(3, _omitFieldNames ? '' : 'unknown3')
    ..aQS(4, _omitFieldNames ? '' : 'model');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceInfo copyWith(void Function(DeviceInfo) updates) =>
      super.copyWith((message) => updates(message as DeviceInfo)) as DeviceInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceInfo() / DeviceInfo.new instead')
  static DeviceInfo create() => DeviceInfo._();
  static $pb.GeneratedMessage $_createMessage() => DeviceInfo._();
  @$core.override
  DeviceInfo createEmptyInstance() => DeviceInfo._();
  @$core.pragma('dart2js:noInline')
  static DeviceInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceInfo>(DeviceInfo.$_createMessage);
  static DeviceInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get serialNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set serialNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSerialNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearSerialNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get firmware => $_getSZ(1);
  @$pb.TagNumber(2)
  set firmware($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFirmware() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirmware() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get unknown3 => $_getSZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);
}

class Clock extends $pb.GeneratedMessage {
  factory Clock({
    $0.Date? date,
    $0.Time? time,
    $0.TimeZone? timezone,
    $core.bool? isNot24hour,
  }) {
    final result = Clock._();
    if (date != null) result.date = date;
    if (time != null) result.time = time;
    if (timezone != null) result.timezone = timezone;
    if (isNot24hour != null) result.isNot24hour = isNot24hour;
    return result;
  }

  Clock._();

  factory Clock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Clock()..mergeFromBuffer(data, registry);
  factory Clock.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Clock()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Clock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Clock.$_createMessage)
    ..aQM<$0.Date>(1, _omitFieldNames ? '' : 'date', subBuilder: $0.Date.$_createMessage)
    ..aQM<$0.Time>(2, _omitFieldNames ? '' : 'time', subBuilder: $0.Time.$_createMessage)
    ..aQM<$0.TimeZone>(3, _omitFieldNames ? '' : 'timezone', subBuilder: $0.TimeZone.$_createMessage)
    ..aOB(4, _omitFieldNames ? '' : 'isNot24hour', protoName: 'isNot24hour');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Clock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Clock copyWith(void Function(Clock) updates) => super.copyWith((message) => updates(message as Clock)) as Clock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Clock() / Clock.new instead')
  static Clock create() => Clock._();
  static $pb.GeneratedMessage $_createMessage() => Clock._();
  @$core.override
  Clock createEmptyInstance() => Clock._();
  @$core.pragma('dart2js:noInline')
  static Clock getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Clock>(Clock.$_createMessage);
  static Clock? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Date get date => $_getN(0);
  @$pb.TagNumber(1)
  set date($0.Date value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDate() => $_has(0);
  @$pb.TagNumber(1)
  void clearDate() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Date ensureDate() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Time get time => $_getN(1);
  @$pb.TagNumber(2)
  set time($0.Time value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Time ensureTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.TimeZone get timezone => $_getN(2);
  @$pb.TagNumber(3)
  set timezone($0.TimeZone value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTimezone() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimezone() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.TimeZone ensureTimezone() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.bool get isNot24hour => $_getBF(3);
  @$pb.TagNumber(4)
  set isNot24hour($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsNot24hour() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsNot24hour() => $_clearField(4);
}

class RaiseToWake extends $pb.GeneratedMessage {
  factory RaiseToWake({
    $core.int? mode,
    $0.HourMinute? start,
    $0.HourMinute? end,
  }) {
    final result = RaiseToWake._();
    if (mode != null) result.mode = mode;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    return result;
  }

  RaiseToWake._();

  factory RaiseToWake.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RaiseToWake()..mergeFromBuffer(data, registry);
  factory RaiseToWake.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RaiseToWake()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RaiseToWake',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: RaiseToWake.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'mode', fieldType: $pb.PbFieldType.OU3)
    ..aOM<$0.HourMinute>(2, _omitFieldNames ? '' : 'start', subBuilder: $0.HourMinute.$_createMessage)
    ..aOM<$0.HourMinute>(3, _omitFieldNames ? '' : 'end', subBuilder: $0.HourMinute.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RaiseToWake clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RaiseToWake copyWith(void Function(RaiseToWake) updates) =>
      super.copyWith((message) => updates(message as RaiseToWake)) as RaiseToWake;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RaiseToWake() / RaiseToWake.new instead')
  static RaiseToWake create() => RaiseToWake._();
  static $pb.GeneratedMessage $_createMessage() => RaiseToWake._();
  @$core.override
  RaiseToWake createEmptyInstance() => RaiseToWake._();
  @$core.pragma('dart2js:noInline')
  static RaiseToWake getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RaiseToWake>(RaiseToWake.$_createMessage);
  static RaiseToWake? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get mode => $_getIZ(0);
  @$pb.TagNumber(1)
  set mode($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.HourMinute get start => $_getN(1);
  @$pb.TagNumber(2)
  set start($0.HourMinute value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStart() => $_has(1);
  @$pb.TagNumber(2)
  void clearStart() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.HourMinute ensureStart() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.HourMinute get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($0.HourMinute value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.HourMinute ensureEnd() => $_ensure(2);
}

class SimpleWidgets extends $pb.GeneratedMessage {
  factory SimpleWidgets({
    $core.Iterable<SimpleWidget>? simpleWidget,
    $core.int? unk2,
    $core.int? unk3,
  }) {
    final result = SimpleWidgets._();
    if (simpleWidget != null) result.simpleWidget.addAll(simpleWidget);
    if (unk2 != null) result.unk2 = unk2;
    if (unk3 != null) result.unk3 = unk3;
    return result;
  }

  SimpleWidgets._();

  factory SimpleWidgets.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SimpleWidgets()..mergeFromBuffer(data, registry);
  factory SimpleWidgets.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SimpleWidgets()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SimpleWidgets',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: SimpleWidgets.$_createMessage)
    ..pPM<SimpleWidget>(1, _omitFieldNames ? '' : 'simpleWidget',
        protoName: 'simpleWidget', subBuilder: SimpleWidget.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'unk2', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'unk3', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SimpleWidgets clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SimpleWidgets copyWith(void Function(SimpleWidgets) updates) =>
      super.copyWith((message) => updates(message as SimpleWidgets)) as SimpleWidgets;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SimpleWidgets() / SimpleWidgets.new instead')
  static SimpleWidgets create() => SimpleWidgets._();
  static $pb.GeneratedMessage $_createMessage() => SimpleWidgets._();
  @$core.override
  SimpleWidgets createEmptyInstance() => SimpleWidgets._();
  @$core.pragma('dart2js:noInline')
  static SimpleWidgets getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SimpleWidgets>(SimpleWidgets.$_createMessage);
  static SimpleWidgets? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SimpleWidget> get simpleWidget => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get unk2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unk2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnk2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnk2() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unk3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unk3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnk3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnk3() => $_clearField(3);
}

class SimpleWidget extends $pb.GeneratedMessage {
  factory SimpleWidget({
    $core.int? unk1,
    $core.bool? enabled,
    $core.int? unk3,
  }) {
    final result = SimpleWidget._();
    if (unk1 != null) result.unk1 = unk1;
    if (enabled != null) result.enabled = enabled;
    if (unk3 != null) result.unk3 = unk3;
    return result;
  }

  SimpleWidget._();

  factory SimpleWidget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SimpleWidget()..mergeFromBuffer(data, registry);
  factory SimpleWidget.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SimpleWidget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SimpleWidget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: SimpleWidget.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unk1', fieldType: $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aI(3, _omitFieldNames ? '' : 'unk3', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SimpleWidget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SimpleWidget copyWith(void Function(SimpleWidget) updates) =>
      super.copyWith((message) => updates(message as SimpleWidget)) as SimpleWidget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SimpleWidget() / SimpleWidget.new instead')
  static SimpleWidget create() => SimpleWidget._();
  static $pb.GeneratedMessage $_createMessage() => SimpleWidget._();
  @$core.override
  SimpleWidget createEmptyInstance() => SimpleWidget._();
  @$core.pragma('dart2js:noInline')
  static SimpleWidget getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SimpleWidget>(SimpleWidget.$_createMessage);
  static SimpleWidget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unk1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unk1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnk1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnk1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unk3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unk3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnk3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnk3() => $_clearField(3);
}

class DisplayItems extends $pb.GeneratedMessage {
  factory DisplayItems({
    $core.Iterable<DisplayItem>? displayItem,
  }) {
    final result = DisplayItems._();
    if (displayItem != null) result.displayItem.addAll(displayItem);
    return result;
  }

  DisplayItems._();

  factory DisplayItems.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisplayItems()..mergeFromBuffer(data, registry);
  factory DisplayItems.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisplayItems()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DisplayItems',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DisplayItems.$_createMessage)
    ..pPM<DisplayItem>(1, _omitFieldNames ? '' : 'displayItem',
        protoName: 'displayItem', subBuilder: DisplayItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayItems clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayItems copyWith(void Function(DisplayItems) updates) =>
      super.copyWith((message) => updates(message as DisplayItems)) as DisplayItems;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DisplayItems() / DisplayItems.new instead')
  static DisplayItems create() => DisplayItems._();
  static $pb.GeneratedMessage $_createMessage() => DisplayItems._();
  @$core.override
  DisplayItems createEmptyInstance() => DisplayItems._();
  @$core.pragma('dart2js:noInline')
  static DisplayItems getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DisplayItems>(DisplayItems.$_createMessage);
  static DisplayItems? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DisplayItem> get displayItem => $_getList(0);
}

class DisplayItem extends $pb.GeneratedMessage {
  factory DisplayItem({
    $core.String? code,
    $core.String? name,
    $core.bool? disabled,
    $core.int? isSettings,
    $core.int? unknown5,
    $core.bool? inMoreSection,
  }) {
    final result = DisplayItem._();
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (disabled != null) result.disabled = disabled;
    if (isSettings != null) result.isSettings = isSettings;
    if (unknown5 != null) result.unknown5 = unknown5;
    if (inMoreSection != null) result.inMoreSection = inMoreSection;
    return result;
  }

  DisplayItem._();

  factory DisplayItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisplayItem()..mergeFromBuffer(data, registry);
  factory DisplayItem.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DisplayItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DisplayItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DisplayItem.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOB(3, _omitFieldNames ? '' : 'disabled')
    ..aI(4, _omitFieldNames ? '' : 'isSettings', protoName: 'isSettings', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'unknown5', fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'inMoreSection', protoName: 'inMoreSection')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayItem copyWith(void Function(DisplayItem) updates) =>
      super.copyWith((message) => updates(message as DisplayItem)) as DisplayItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DisplayItem() / DisplayItem.new instead')
  static DisplayItem create() => DisplayItem._();
  static $pb.GeneratedMessage $_createMessage() => DisplayItem._();
  @$core.override
  DisplayItem createEmptyInstance() => DisplayItem._();
  @$core.pragma('dart2js:noInline')
  static DisplayItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DisplayItem>(DisplayItem.$_createMessage);
  static DisplayItem? _defaultInstance;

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

  @$pb.TagNumber(3)
  $core.bool get disabled => $_getBF(2);
  @$pb.TagNumber(3)
  set disabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get isSettings => $_getIZ(3);
  @$pb.TagNumber(4)
  set isSettings($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsSettings() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsSettings() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get unknown5 => $_getIZ(4);
  @$pb.TagNumber(5)
  set unknown5($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnknown5() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnknown5() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get inMoreSection => $_getBF(5);
  @$pb.TagNumber(6)
  set inMoreSection($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInMoreSection() => $_has(5);
  @$pb.TagNumber(6)
  void clearInMoreSection() => $_clearField(6);
}

class Camera extends $pb.GeneratedMessage {
  factory Camera({
    $core.bool? enabled,
  }) {
    final result = Camera._();
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  Camera._();

  factory Camera.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Camera()..mergeFromBuffer(data, registry);
  factory Camera.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Camera()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Camera',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Camera.$_createMessage)
    ..a<$core.bool>(1, _omitFieldNames ? '' : 'enabled', $pb.PbFieldType.QB);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Camera clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Camera copyWith(void Function(Camera) updates) => super.copyWith((message) => updates(message as Camera)) as Camera;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Camera() / Camera.new instead')
  static Camera create() => Camera._();
  static $pb.GeneratedMessage $_createMessage() => Camera._();
  @$core.override
  Camera createEmptyInstance() => Camera._();
  @$core.pragma('dart2js:noInline')
  static Camera getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Camera>(Camera.$_createMessage);
  static Camera? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);
}

class Language extends $pb.GeneratedMessage {
  factory Language({
    $core.String? code,
  }) {
    final result = Language._();
    if (code != null) result.code = code;
    return result;
  }

  Language._();

  factory Language.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Language()..mergeFromBuffer(data, registry);
  factory Language.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Language()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Language',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Language.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Language clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Language copyWith(void Function(Language) updates) =>
      super.copyWith((message) => updates(message as Language)) as Language;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Language() / Language.new instead')
  static Language create() => Language._();
  static $pb.GeneratedMessage $_createMessage() => Language._();
  @$core.override
  Language createEmptyInstance() => Language._();
  @$core.pragma('dart2js:noInline')
  static Language getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Language>(Language.$_createMessage);
  static Language? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);
}

class WorkoutTypes extends $pb.GeneratedMessage {
  factory WorkoutTypes({
    $core.Iterable<WorkoutType>? workoutType,
    $core.int? unknown2,
  }) {
    final result = WorkoutTypes._();
    if (workoutType != null) result.workoutType.addAll(workoutType);
    if (unknown2 != null) result.unknown2 = unknown2;
    return result;
  }

  WorkoutTypes._();

  factory WorkoutTypes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutTypes()..mergeFromBuffer(data, registry);
  factory WorkoutTypes.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutTypes()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutTypes',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutTypes.$_createMessage)
    ..pPM<WorkoutType>(1, _omitFieldNames ? '' : 'workoutType',
        protoName: 'workoutType', subBuilder: WorkoutType.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutTypes clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutTypes copyWith(void Function(WorkoutTypes) updates) =>
      super.copyWith((message) => updates(message as WorkoutTypes)) as WorkoutTypes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutTypes() / WorkoutTypes.new instead')
  static WorkoutTypes create() => WorkoutTypes._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutTypes._();
  @$core.override
  WorkoutTypes createEmptyInstance() => WorkoutTypes._();
  @$core.pragma('dart2js:noInline')
  static WorkoutTypes getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutTypes>(WorkoutTypes.$_createMessage);
  static WorkoutTypes? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WorkoutType> get workoutType => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);
}

class WorkoutType extends $pb.GeneratedMessage {
  factory WorkoutType({
    $core.int? type,
    $core.int? unknown2,
  }) {
    final result = WorkoutType._();
    if (type != null) result.type = type;
    if (unknown2 != null) result.unknown2 = unknown2;
    return result;
  }

  WorkoutType._();

  factory WorkoutType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutType()..mergeFromBuffer(data, registry);
  factory WorkoutType.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkoutType()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WorkoutType',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WorkoutType.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkoutType copyWith(void Function(WorkoutType) updates) =>
      super.copyWith((message) => updates(message as WorkoutType)) as WorkoutType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkoutType() / WorkoutType.new instead')
  static WorkoutType create() => WorkoutType._();
  static $pb.GeneratedMessage $_createMessage() => WorkoutType._();
  @$core.override
  WorkoutType createEmptyInstance() => WorkoutType._();
  @$core.pragma('dart2js:noInline')
  static WorkoutType getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkoutType>(WorkoutType.$_createMessage);
  static WorkoutType? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get type => $_getIZ(0);
  @$pb.TagNumber(1)
  set type($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);
}

class WidgetScreens extends $pb.GeneratedMessage {
  factory WidgetScreens({
    $core.Iterable<WidgetScreen>? widgetScreen,
    $core.int? isFullList,
    WidgetsCapabilities? widgetsCapabilities,
  }) {
    final result = WidgetScreens._();
    if (widgetScreen != null) result.widgetScreen.addAll(widgetScreen);
    if (isFullList != null) result.isFullList = isFullList;
    if (widgetsCapabilities != null) result.widgetsCapabilities = widgetsCapabilities;
    return result;
  }

  WidgetScreens._();

  factory WidgetScreens.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetScreens()..mergeFromBuffer(data, registry);
  factory WidgetScreens.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetScreens()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WidgetScreens',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WidgetScreens.$_createMessage)
    ..pPM<WidgetScreen>(1, _omitFieldNames ? '' : 'widgetScreen',
        protoName: 'widgetScreen', subBuilder: WidgetScreen.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'isFullList', protoName: 'isFullList', fieldType: $pb.PbFieldType.OU3)
    ..aOM<WidgetsCapabilities>(3, _omitFieldNames ? '' : 'widgetsCapabilities',
        protoName: 'widgetsCapabilities', subBuilder: WidgetsCapabilities.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetScreens clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetScreens copyWith(void Function(WidgetScreens) updates) =>
      super.copyWith((message) => updates(message as WidgetScreens)) as WidgetScreens;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WidgetScreens() / WidgetScreens.new instead')
  static WidgetScreens create() => WidgetScreens._();
  static $pb.GeneratedMessage $_createMessage() => WidgetScreens._();
  @$core.override
  WidgetScreens createEmptyInstance() => WidgetScreens._();
  @$core.pragma('dart2js:noInline')
  static WidgetScreens getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WidgetScreens>(WidgetScreens.$_createMessage);
  static WidgetScreens? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WidgetScreen> get widgetScreen => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get isFullList => $_getIZ(1);
  @$pb.TagNumber(2)
  set isFullList($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsFullList() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsFullList() => $_clearField(2);

  @$pb.TagNumber(3)
  WidgetsCapabilities get widgetsCapabilities => $_getN(2);
  @$pb.TagNumber(3)
  set widgetsCapabilities(WidgetsCapabilities value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasWidgetsCapabilities() => $_has(2);
  @$pb.TagNumber(3)
  void clearWidgetsCapabilities() => $_clearField(3);
  @$pb.TagNumber(3)
  WidgetsCapabilities ensureWidgetsCapabilities() => $_ensure(2);
}

class WidgetsCapabilities extends $pb.GeneratedMessage {
  factory WidgetsCapabilities({
    $core.int? minWidgets,
    $core.int? maxWidgets,
    $core.int? supportedLayoutStyles,
  }) {
    final result = WidgetsCapabilities._();
    if (minWidgets != null) result.minWidgets = minWidgets;
    if (maxWidgets != null) result.maxWidgets = maxWidgets;
    if (supportedLayoutStyles != null) result.supportedLayoutStyles = supportedLayoutStyles;
    return result;
  }

  WidgetsCapabilities._();

  factory WidgetsCapabilities.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetsCapabilities()..mergeFromBuffer(data, registry);
  factory WidgetsCapabilities.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetsCapabilities()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WidgetsCapabilities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WidgetsCapabilities.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'minWidgets', protoName: 'minWidgets', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'maxWidgets', protoName: 'maxWidgets', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'supportedLayoutStyles',
        protoName: 'supportedLayoutStyles', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetsCapabilities clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetsCapabilities copyWith(void Function(WidgetsCapabilities) updates) =>
      super.copyWith((message) => updates(message as WidgetsCapabilities)) as WidgetsCapabilities;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WidgetsCapabilities() / WidgetsCapabilities.new instead')
  static WidgetsCapabilities create() => WidgetsCapabilities._();
  static $pb.GeneratedMessage $_createMessage() => WidgetsCapabilities._();
  @$core.override
  WidgetsCapabilities createEmptyInstance() => WidgetsCapabilities._();
  @$core.pragma('dart2js:noInline')
  static WidgetsCapabilities getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WidgetsCapabilities>(WidgetsCapabilities.$_createMessage);
  static WidgetsCapabilities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get minWidgets => $_getIZ(0);
  @$pb.TagNumber(1)
  set minWidgets($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinWidgets() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinWidgets() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get maxWidgets => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxWidgets($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxWidgets() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxWidgets() => $_clearField(2);

  /// bitmap:
  /// - 0b0000_0011_0000_0000 (768) on bands
  /// - 0b0000_0000_0000_0111 (7) on some square/round devices (Watch S1 Active)
  /// - 0b0000_0000_1000_0111 (135) on some square/round devices (Redmi Watch 4)
  /// - 0b0111_1100_0000_0000 (31744) on portrait devices (Band 8 Pro)
  @$pb.TagNumber(3)
  $core.int get supportedLayoutStyles => $_getIZ(2);
  @$pb.TagNumber(3)
  set supportedLayoutStyles($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSupportedLayoutStyles() => $_has(2);
  @$pb.TagNumber(3)
  void clearSupportedLayoutStyles() => $_clearField(3);
}

class WidgetScreen extends $pb.GeneratedMessage {
  factory WidgetScreen({
    $core.int? id,
    $core.int? layout,
    $core.Iterable<WidgetPart>? widgetPart,
  }) {
    final result = WidgetScreen._();
    if (id != null) result.id = id;
    if (layout != null) result.layout = layout;
    if (widgetPart != null) result.widgetPart.addAll(widgetPart);
    return result;
  }

  WidgetScreen._();

  factory WidgetScreen.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetScreen()..mergeFromBuffer(data, registry);
  factory WidgetScreen.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetScreen()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WidgetScreen',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WidgetScreen.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'layout', fieldType: $pb.PbFieldType.OU3)
    ..pPM<WidgetPart>(3, _omitFieldNames ? '' : 'widgetPart',
        protoName: 'widgetPart', subBuilder: WidgetPart.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetScreen clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetScreen copyWith(void Function(WidgetScreen) updates) =>
      super.copyWith((message) => updates(message as WidgetScreen)) as WidgetScreen;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WidgetScreen() / WidgetScreen.new instead')
  static WidgetScreen create() => WidgetScreen._();
  static $pb.GeneratedMessage $_createMessage() => WidgetScreen._();
  @$core.override
  WidgetScreen createEmptyInstance() => WidgetScreen._();
  @$core.pragma('dart2js:noInline')
  static WidgetScreen getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WidgetScreen>(WidgetScreen.$_createMessage);
  static WidgetScreen? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get layout => $_getIZ(1);
  @$pb.TagNumber(2)
  set layout($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLayout() => $_has(1);
  @$pb.TagNumber(2)
  void clearLayout() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<WidgetPart> get widgetPart => $_getList(2);
}

class WidgetParts extends $pb.GeneratedMessage {
  factory WidgetParts({
    $core.Iterable<WidgetPart>? widgetPart,
  }) {
    final result = WidgetParts._();
    if (widgetPart != null) result.widgetPart.addAll(widgetPart);
    return result;
  }

  WidgetParts._();

  factory WidgetParts.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetParts()..mergeFromBuffer(data, registry);
  factory WidgetParts.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetParts()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WidgetParts',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WidgetParts.$_createMessage)
    ..pPM<WidgetPart>(1, _omitFieldNames ? '' : 'widgetPart',
        protoName: 'widgetPart', subBuilder: WidgetPart.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetParts clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetParts copyWith(void Function(WidgetParts) updates) =>
      super.copyWith((message) => updates(message as WidgetParts)) as WidgetParts;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WidgetParts() / WidgetParts.new instead')
  static WidgetParts create() => WidgetParts._();
  static $pb.GeneratedMessage $_createMessage() => WidgetParts._();
  @$core.override
  WidgetParts createEmptyInstance() => WidgetParts._();
  @$core.pragma('dart2js:noInline')
  static WidgetParts getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WidgetParts>(WidgetParts.$_createMessage);
  static WidgetParts? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WidgetPart> get widgetPart => $_getList(0);
}

class WidgetPart extends $pb.GeneratedMessage {
  factory WidgetPart({
    $core.int? type,
    $core.int? function,
    $core.int? id,
    $core.String? title,
    $core.int? subType,
    $core.String? appId,
    $core.String? unknown7,
  }) {
    final result = WidgetPart._();
    if (type != null) result.type = type;
    if (function != null) result.function = function;
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (subType != null) result.subType = subType;
    if (appId != null) result.appId = appId;
    if (unknown7 != null) result.unknown7 = unknown7;
    return result;
  }

  WidgetPart._();

  factory WidgetPart.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetPart()..mergeFromBuffer(data, registry);
  factory WidgetPart.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WidgetPart()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WidgetPart',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WidgetPart.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'function', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aI(5, _omitFieldNames ? '' : 'subType', protoName: 'subType', fieldType: $pb.PbFieldType.OU3)
    ..aOS(6, _omitFieldNames ? '' : 'appId', protoName: 'appId')
    ..aOS(7, _omitFieldNames ? '' : 'unknown7')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetPart clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WidgetPart copyWith(void Function(WidgetPart) updates) =>
      super.copyWith((message) => updates(message as WidgetPart)) as WidgetPart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WidgetPart() / WidgetPart.new instead')
  static WidgetPart create() => WidgetPart._();
  static $pb.GeneratedMessage $_createMessage() => WidgetPart._();
  @$core.override
  WidgetPart createEmptyInstance() => WidgetPart._();
  @$core.pragma('dart2js:noInline')
  static WidgetPart getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WidgetPart>(WidgetPart.$_createMessage);
  static WidgetPart? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get type => $_getIZ(0);
  @$pb.TagNumber(1)
  set type($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get function => $_getIZ(1);
  @$pb.TagNumber(2)
  set function($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFunction() => $_has(1);
  @$pb.TagNumber(2)
  void clearFunction() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get id => $_getIZ(2);
  @$pb.TagNumber(3)
  set id($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasId() => $_has(2);
  @$pb.TagNumber(3)
  void clearId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get subType => $_getIZ(4);
  @$pb.TagNumber(5)
  set subType($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubType() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get appId => $_getSZ(5);
  @$pb.TagNumber(6)
  set appId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAppId() => $_has(5);
  @$pb.TagNumber(6)
  void clearAppId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get unknown7 => $_getSZ(6);
  @$pb.TagNumber(7)
  set unknown7($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnknown7() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnknown7() => $_clearField(7);
}

class DoNotDisturb extends $pb.GeneratedMessage {
  factory DoNotDisturb({
    $core.int? status,
  }) {
    final result = DoNotDisturb._();
    if (status != null) result.status = status;
    return result;
  }

  DoNotDisturb._();

  factory DoNotDisturb.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DoNotDisturb()..mergeFromBuffer(data, registry);
  factory DoNotDisturb.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DoNotDisturb()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DoNotDisturb',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DoNotDisturb.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoNotDisturb clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoNotDisturb copyWith(void Function(DoNotDisturb) updates) =>
      super.copyWith((message) => updates(message as DoNotDisturb)) as DoNotDisturb;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DoNotDisturb() / DoNotDisturb.new instead')
  static DoNotDisturb create() => DoNotDisturb._();
  static $pb.GeneratedMessage $_createMessage() => DoNotDisturb._();
  @$core.override
  DoNotDisturb createEmptyInstance() => DoNotDisturb._();
  @$core.pragma('dart2js:noInline')
  static DoNotDisturb getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DoNotDisturb>(DoNotDisturb.$_createMessage);
  static DoNotDisturb? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get status => $_getIZ(0);
  @$pb.TagNumber(1)
  set status($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
}

class MiscSettingGet extends $pb.GeneratedMessage {
  factory MiscSettingGet({
    $core.int? setting,
  }) {
    final result = MiscSettingGet._();
    if (setting != null) result.setting = setting;
    return result;
  }

  MiscSettingGet._();

  factory MiscSettingGet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscSettingGet()..mergeFromBuffer(data, registry);
  factory MiscSettingGet.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscSettingGet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MiscSettingGet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: MiscSettingGet.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'setting', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscSettingGet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscSettingGet copyWith(void Function(MiscSettingGet) updates) =>
      super.copyWith((message) => updates(message as MiscSettingGet)) as MiscSettingGet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MiscSettingGet() / MiscSettingGet.new instead')
  static MiscSettingGet create() => MiscSettingGet._();
  static $pb.GeneratedMessage $_createMessage() => MiscSettingGet._();
  @$core.override
  MiscSettingGet createEmptyInstance() => MiscSettingGet._();
  @$core.pragma('dart2js:noInline')
  static MiscSettingGet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MiscSettingGet>(MiscSettingGet.$_createMessage);
  static MiscSettingGet? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get setting => $_getIZ(0);
  @$pb.TagNumber(1)
  set setting($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSetting() => $_has(0);
  @$pb.TagNumber(1)
  void clearSetting() => $_clearField(1);
}

class MiscSettingSet extends $pb.GeneratedMessage {
  factory MiscSettingSet({
    MiscNotificationSettings? miscNotificationSettings,
    DndSync? dndSync,
    WearingMode? wearingMode,
  }) {
    final result = MiscSettingSet._();
    if (miscNotificationSettings != null) result.miscNotificationSettings = miscNotificationSettings;
    if (dndSync != null) result.dndSync = dndSync;
    if (wearingMode != null) result.wearingMode = wearingMode;
    return result;
  }

  MiscSettingSet._();

  factory MiscSettingSet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscSettingSet()..mergeFromBuffer(data, registry);
  factory MiscSettingSet.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscSettingSet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MiscSettingSet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: MiscSettingSet.$_createMessage)
    ..aOM<MiscNotificationSettings>(1, _omitFieldNames ? '' : 'miscNotificationSettings',
        protoName: 'miscNotificationSettings', subBuilder: MiscNotificationSettings.$_createMessage)
    ..aOM<DndSync>(2, _omitFieldNames ? '' : 'dndSync', protoName: 'dndSync', subBuilder: DndSync.$_createMessage)
    ..aOM<WearingMode>(3, _omitFieldNames ? '' : 'wearingMode',
        protoName: 'wearingMode', subBuilder: WearingMode.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscSettingSet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscSettingSet copyWith(void Function(MiscSettingSet) updates) =>
      super.copyWith((message) => updates(message as MiscSettingSet)) as MiscSettingSet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MiscSettingSet() / MiscSettingSet.new instead')
  static MiscSettingSet create() => MiscSettingSet._();
  static $pb.GeneratedMessage $_createMessage() => MiscSettingSet._();
  @$core.override
  MiscSettingSet createEmptyInstance() => MiscSettingSet._();
  @$core.pragma('dart2js:noInline')
  static MiscSettingSet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MiscSettingSet>(MiscSettingSet.$_createMessage);
  static MiscSettingSet? _defaultInstance;

  @$pb.TagNumber(1)
  MiscNotificationSettings get miscNotificationSettings => $_getN(0);
  @$pb.TagNumber(1)
  set miscNotificationSettings(MiscNotificationSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMiscNotificationSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearMiscNotificationSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  MiscNotificationSettings ensureMiscNotificationSettings() => $_ensure(0);

  @$pb.TagNumber(2)
  DndSync get dndSync => $_getN(1);
  @$pb.TagNumber(2)
  set dndSync(DndSync value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDndSync() => $_has(1);
  @$pb.TagNumber(2)
  void clearDndSync() => $_clearField(2);
  @$pb.TagNumber(2)
  DndSync ensureDndSync() => $_ensure(1);

  @$pb.TagNumber(3)
  WearingMode get wearingMode => $_getN(2);
  @$pb.TagNumber(3)
  set wearingMode(WearingMode value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasWearingMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearWearingMode() => $_clearField(3);
  @$pb.TagNumber(3)
  WearingMode ensureWearingMode() => $_ensure(2);
}

class MiscNotificationSettings extends $pb.GeneratedMessage {
  factory MiscNotificationSettings({
    $core.int? wakeScreen,
    $core.int? onlyWhenPhoneLocked,
    $core.int? onlyWhenWorn,
  }) {
    final result = MiscNotificationSettings._();
    if (wakeScreen != null) result.wakeScreen = wakeScreen;
    if (onlyWhenPhoneLocked != null) result.onlyWhenPhoneLocked = onlyWhenPhoneLocked;
    if (onlyWhenWorn != null) result.onlyWhenWorn = onlyWhenWorn;
    return result;
  }

  MiscNotificationSettings._();

  factory MiscNotificationSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscNotificationSettings()..mergeFromBuffer(data, registry);
  factory MiscNotificationSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MiscNotificationSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MiscNotificationSettings',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: MiscNotificationSettings.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'wakeScreen', protoName: 'wakeScreen', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'onlyWhenPhoneLocked',
        protoName: 'onlyWhenPhoneLocked', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'onlyWhenWorn', protoName: 'onlyWhenWorn', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscNotificationSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MiscNotificationSettings copyWith(void Function(MiscNotificationSettings) updates) =>
      super.copyWith((message) => updates(message as MiscNotificationSettings)) as MiscNotificationSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MiscNotificationSettings() / MiscNotificationSettings.new instead')
  static MiscNotificationSettings create() => MiscNotificationSettings._();
  static $pb.GeneratedMessage $_createMessage() => MiscNotificationSettings._();
  @$core.override
  MiscNotificationSettings createEmptyInstance() => MiscNotificationSettings._();
  @$core.pragma('dart2js:noInline')
  static MiscNotificationSettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MiscNotificationSettings>(MiscNotificationSettings.$_createMessage);
  static MiscNotificationSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get wakeScreen => $_getIZ(0);
  @$pb.TagNumber(1)
  set wakeScreen($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWakeScreen() => $_has(0);
  @$pb.TagNumber(1)
  void clearWakeScreen() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get onlyWhenPhoneLocked => $_getIZ(1);
  @$pb.TagNumber(2)
  set onlyWhenPhoneLocked($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOnlyWhenPhoneLocked() => $_has(1);
  @$pb.TagNumber(2)
  void clearOnlyWhenPhoneLocked() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get onlyWhenWorn => $_getIZ(2);
  @$pb.TagNumber(3)
  set onlyWhenWorn($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOnlyWhenWorn() => $_has(2);
  @$pb.TagNumber(3)
  void clearOnlyWhenWorn() => $_clearField(3);
}

class DndSync extends $pb.GeneratedMessage {
  factory DndSync({
    $core.int? enabled,
  }) {
    final result = DndSync._();
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  DndSync._();

  factory DndSync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DndSync()..mergeFromBuffer(data, registry);
  factory DndSync.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DndSync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DndSync',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: DndSync.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'enabled', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DndSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DndSync copyWith(void Function(DndSync) updates) =>
      super.copyWith((message) => updates(message as DndSync)) as DndSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DndSync() / DndSync.new instead')
  static DndSync create() => DndSync._();
  static $pb.GeneratedMessage $_createMessage() => DndSync._();
  @$core.override
  DndSync createEmptyInstance() => DndSync._();
  @$core.pragma('dart2js:noInline')
  static DndSync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DndSync>(DndSync.$_createMessage);
  static DndSync? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get enabled => $_getIZ(0);
  @$pb.TagNumber(1)
  set enabled($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);
}

class WearingMode extends $pb.GeneratedMessage {
  factory WearingMode({
    $core.int? mode,
  }) {
    final result = WearingMode._();
    if (mode != null) result.mode = mode;
    return result;
  }

  WearingMode._();

  factory WearingMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WearingMode()..mergeFromBuffer(data, registry);
  factory WearingMode.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WearingMode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WearingMode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: WearingMode.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'mode', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WearingMode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WearingMode copyWith(void Function(WearingMode) updates) =>
      super.copyWith((message) => updates(message as WearingMode)) as WearingMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WearingMode() / WearingMode.new instead')
  static WearingMode create() => WearingMode._();
  static $pb.GeneratedMessage $_createMessage() => WearingMode._();
  @$core.override
  WearingMode createEmptyInstance() => WearingMode._();
  @$core.pragma('dart2js:noInline')
  static WearingMode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WearingMode>(WearingMode.$_createMessage);
  static WearingMode? _defaultInstance;

  /// 0 Band Mode (wristband)
  /// 1 Pebble Mode (show buckle)
  /// 2 Necklace mode (neck strap)
  @$pb.TagNumber(1)
  $core.int get mode => $_getIZ(0);
  @$pb.TagNumber(1)
  set mode($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);
}

class FirmwareInstallRequest extends $pb.GeneratedMessage {
  factory FirmwareInstallRequest({
    $core.int? unknown1,
    $core.int? unknown2,
    $core.String? version,
    $core.String? md5,
  }) {
    final result = FirmwareInstallRequest._();
    if (unknown1 != null) result.unknown1 = unknown1;
    if (unknown2 != null) result.unknown2 = unknown2;
    if (version != null) result.version = version;
    if (md5 != null) result.md5 = md5;
    return result;
  }

  FirmwareInstallRequest._();

  factory FirmwareInstallRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstallRequest()..mergeFromBuffer(data, registry);
  factory FirmwareInstallRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstallRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FirmwareInstallRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: FirmwareInstallRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..aOS(4, _omitFieldNames ? '' : 'md5')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstallRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstallRequest copyWith(void Function(FirmwareInstallRequest) updates) =>
      super.copyWith((message) => updates(message as FirmwareInstallRequest)) as FirmwareInstallRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareInstallRequest() / FirmwareInstallRequest.new instead')
  static FirmwareInstallRequest create() => FirmwareInstallRequest._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareInstallRequest._();
  @$core.override
  FirmwareInstallRequest createEmptyInstance() => FirmwareInstallRequest._();
  @$core.pragma('dart2js:noInline')
  static FirmwareInstallRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FirmwareInstallRequest>(FirmwareInstallRequest.$_createMessage);
  static FirmwareInstallRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get md5 => $_getSZ(3);
  @$pb.TagNumber(4)
  set md5($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMd5() => $_has(3);
  @$pb.TagNumber(4)
  void clearMd5() => $_clearField(4);
}

class FirmwareInstallResponse extends $pb.GeneratedMessage {
  factory FirmwareInstallResponse({
    $core.int? status,
  }) {
    final result = FirmwareInstallResponse._();
    if (status != null) result.status = status;
    return result;
  }

  FirmwareInstallResponse._();

  factory FirmwareInstallResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstallResponse()..mergeFromBuffer(data, registry);
  factory FirmwareInstallResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FirmwareInstallResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FirmwareInstallResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: FirmwareInstallResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstallResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FirmwareInstallResponse copyWith(void Function(FirmwareInstallResponse) updates) =>
      super.copyWith((message) => updates(message as FirmwareInstallResponse)) as FirmwareInstallResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FirmwareInstallResponse() / FirmwareInstallResponse.new instead')
  static FirmwareInstallResponse create() => FirmwareInstallResponse._();
  static $pb.GeneratedMessage $_createMessage() => FirmwareInstallResponse._();
  @$core.override
  FirmwareInstallResponse createEmptyInstance() => FirmwareInstallResponse._();
  @$core.pragma('dart2js:noInline')
  static FirmwareInstallResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FirmwareInstallResponse>(FirmwareInstallResponse.$_createMessage);
  static FirmwareInstallResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get status => $_getIZ(0);
  @$pb.TagNumber(1)
  set status($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
}

class Password extends $pb.GeneratedMessage {
  factory Password({
    $core.int? state,
    $core.String? password,
    $core.int? unknown3,
  }) {
    final result = Password._();
    if (state != null) result.state = state;
    if (password != null) result.password = password;
    if (unknown3 != null) result.unknown3 = unknown3;
    return result;
  }

  Password._();

  factory Password.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Password()..mergeFromBuffer(data, registry);
  factory Password.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Password()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Password',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Password.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'state', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..aI(3, _omitFieldNames ? '' : 'unknown3', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Password clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Password copyWith(void Function(Password) updates) =>
      super.copyWith((message) => updates(message as Password)) as Password;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Password() / Password.new instead')
  static Password create() => Password._();
  static $pb.GeneratedMessage $_createMessage() => Password._();
  @$core.override
  Password createEmptyInstance() => Password._();
  @$core.pragma('dart2js:noInline')
  static Password getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Password>(Password.$_createMessage);
  static Password? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get state => $_getIZ(0);
  @$pb.TagNumber(1)
  set state($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get unknown3 => $_getIZ(2);
  @$pb.TagNumber(3)
  set unknown3($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnknown3() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnknown3() => $_clearField(3);
}

class PhoneSilentModeGet extends $pb.GeneratedMessage {
  factory PhoneSilentModeGet({
    $core.int? unknown1,
  }) {
    final result = PhoneSilentModeGet._();
    if (unknown1 != null) result.unknown1 = unknown1;
    return result;
  }

  PhoneSilentModeGet._();

  factory PhoneSilentModeGet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentModeGet()..mergeFromBuffer(data, registry);
  factory PhoneSilentModeGet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentModeGet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PhoneSilentModeGet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: PhoneSilentModeGet.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'unknown1', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentModeGet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentModeGet copyWith(void Function(PhoneSilentModeGet) updates) =>
      super.copyWith((message) => updates(message as PhoneSilentModeGet)) as PhoneSilentModeGet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PhoneSilentModeGet() / PhoneSilentModeGet.new instead')
  static PhoneSilentModeGet create() => PhoneSilentModeGet._();
  static $pb.GeneratedMessage $_createMessage() => PhoneSilentModeGet._();
  @$core.override
  PhoneSilentModeGet createEmptyInstance() => PhoneSilentModeGet._();
  @$core.pragma('dart2js:noInline')
  static PhoneSilentModeGet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PhoneSilentModeGet>(PhoneSilentModeGet.$_createMessage);
  static PhoneSilentModeGet? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get unknown1 => $_getIZ(0);
  @$pb.TagNumber(1)
  set unknown1($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnknown1() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnknown1() => $_clearField(1);
}

class PhoneSilentModeSet extends $pb.GeneratedMessage {
  factory PhoneSilentModeSet({
    PhoneSilentMode? phoneSilentMode,
  }) {
    final result = PhoneSilentModeSet._();
    if (phoneSilentMode != null) result.phoneSilentMode = phoneSilentMode;
    return result;
  }

  PhoneSilentModeSet._();

  factory PhoneSilentModeSet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentModeSet()..mergeFromBuffer(data, registry);
  factory PhoneSilentModeSet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentModeSet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PhoneSilentModeSet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: PhoneSilentModeSet.$_createMessage)
    ..aOM<PhoneSilentMode>(1, _omitFieldNames ? '' : 'phoneSilentMode',
        protoName: 'phoneSilentMode', subBuilder: PhoneSilentMode.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentModeSet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentModeSet copyWith(void Function(PhoneSilentModeSet) updates) =>
      super.copyWith((message) => updates(message as PhoneSilentModeSet)) as PhoneSilentModeSet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PhoneSilentModeSet() / PhoneSilentModeSet.new instead')
  static PhoneSilentModeSet create() => PhoneSilentModeSet._();
  static $pb.GeneratedMessage $_createMessage() => PhoneSilentModeSet._();
  @$core.override
  PhoneSilentModeSet createEmptyInstance() => PhoneSilentModeSet._();
  @$core.pragma('dart2js:noInline')
  static PhoneSilentModeSet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PhoneSilentModeSet>(PhoneSilentModeSet.$_createMessage);
  static PhoneSilentModeSet? _defaultInstance;

  @$pb.TagNumber(1)
  PhoneSilentMode get phoneSilentMode => $_getN(0);
  @$pb.TagNumber(1)
  set phoneSilentMode(PhoneSilentMode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPhoneSilentMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhoneSilentMode() => $_clearField(1);
  @$pb.TagNumber(1)
  PhoneSilentMode ensurePhoneSilentMode() => $_ensure(0);
}

class PhoneSilentMode extends $pb.GeneratedMessage {
  factory PhoneSilentMode({
    $core.bool? silent,
  }) {
    final result = PhoneSilentMode._();
    if (silent != null) result.silent = silent;
    return result;
  }

  PhoneSilentMode._();

  factory PhoneSilentMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentMode()..mergeFromBuffer(data, registry);
  factory PhoneSilentMode.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneSilentMode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PhoneSilentMode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: PhoneSilentMode.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'silent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentMode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneSilentMode copyWith(void Function(PhoneSilentMode) updates) =>
      super.copyWith((message) => updates(message as PhoneSilentMode)) as PhoneSilentMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PhoneSilentMode() / PhoneSilentMode.new instead')
  static PhoneSilentMode create() => PhoneSilentMode._();
  static $pb.GeneratedMessage $_createMessage() => PhoneSilentMode._();
  @$core.override
  PhoneSilentMode createEmptyInstance() => PhoneSilentMode._();
  @$core.pragma('dart2js:noInline')
  static PhoneSilentMode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PhoneSilentMode>(PhoneSilentMode.$_createMessage);
  static PhoneSilentMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get silent => $_getBF(0);
  @$pb.TagNumber(1)
  set silent($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSilent() => $_has(0);
  @$pb.TagNumber(1)
  void clearSilent() => $_clearField(1);
}

class VibrationPatterns extends $pb.GeneratedMessage {
  factory VibrationPatterns({
    $core.Iterable<VibrationNotificationType>? notificationType,
    $core.int? unknown2,
    $core.Iterable<CustomVibrationPattern>? customVibrationPattern,
  }) {
    final result = VibrationPatterns._();
    if (notificationType != null) result.notificationType.addAll(notificationType);
    if (unknown2 != null) result.unknown2 = unknown2;
    if (customVibrationPattern != null) result.customVibrationPattern.addAll(customVibrationPattern);
    return result;
  }

  VibrationPatterns._();

  factory VibrationPatterns.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationPatterns()..mergeFromBuffer(data, registry);
  factory VibrationPatterns.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationPatterns()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VibrationPatterns',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VibrationPatterns.$_createMessage)
    ..pPM<VibrationNotificationType>(1, _omitFieldNames ? '' : 'notificationType',
        protoName: 'notificationType', subBuilder: VibrationNotificationType.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'unknown2', fieldType: $pb.PbFieldType.OU3)
    ..pPM<CustomVibrationPattern>(3, _omitFieldNames ? '' : 'customVibrationPattern',
        protoName: 'customVibrationPattern', subBuilder: CustomVibrationPattern.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationPatterns clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationPatterns copyWith(void Function(VibrationPatterns) updates) =>
      super.copyWith((message) => updates(message as VibrationPatterns)) as VibrationPatterns;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VibrationPatterns() / VibrationPatterns.new instead')
  static VibrationPatterns create() => VibrationPatterns._();
  static $pb.GeneratedMessage $_createMessage() => VibrationPatterns._();
  @$core.override
  VibrationPatterns createEmptyInstance() => VibrationPatterns._();
  @$core.pragma('dart2js:noInline')
  static VibrationPatterns getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VibrationPatterns>(VibrationPatterns.$_createMessage);
  static VibrationPatterns? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<VibrationNotificationType> get notificationType => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get unknown2 => $_getIZ(1);
  @$pb.TagNumber(2)
  set unknown2($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnknown2() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnknown2() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<CustomVibrationPattern> get customVibrationPattern => $_getList(2);
}

class CustomVibrationPattern extends $pb.GeneratedMessage {
  factory CustomVibrationPattern({
    $core.int? id,
    $core.String? name,
    $core.Iterable<Vibration>? vibration,
    $core.int? type,
  }) {
    final result = CustomVibrationPattern._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (vibration != null) result.vibration.addAll(vibration);
    if (type != null) result.type = type;
    return result;
  }

  CustomVibrationPattern._();

  factory CustomVibrationPattern.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomVibrationPattern()..mergeFromBuffer(data, registry);
  factory CustomVibrationPattern.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomVibrationPattern()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CustomVibrationPattern',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: CustomVibrationPattern.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..pPM<Vibration>(3, _omitFieldNames ? '' : 'vibration', subBuilder: Vibration.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomVibrationPattern clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomVibrationPattern copyWith(void Function(CustomVibrationPattern) updates) =>
      super.copyWith((message) => updates(message as CustomVibrationPattern)) as CustomVibrationPattern;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CustomVibrationPattern() / CustomVibrationPattern.new instead')
  static CustomVibrationPattern create() => CustomVibrationPattern._();
  static $pb.GeneratedMessage $_createMessage() => CustomVibrationPattern._();
  @$core.override
  CustomVibrationPattern createEmptyInstance() => CustomVibrationPattern._();
  @$core.pragma('dart2js:noInline')
  static CustomVibrationPattern getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomVibrationPattern>(CustomVibrationPattern.$_createMessage);
  static CustomVibrationPattern? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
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

  /// The band never populates the segments on a GET response, only on create/update (phone -> watch)
  @$pb.TagNumber(3)
  $pb.PbList<Vibration> get vibration => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get type => $_getIZ(3);
  @$pb.TagNumber(4)
  set type($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);
}

class VibrationNotificationType extends $pb.GeneratedMessage {
  factory VibrationNotificationType({
    $core.int? notificationType,
    $core.int? preset,
  }) {
    final result = VibrationNotificationType._();
    if (notificationType != null) result.notificationType = notificationType;
    if (preset != null) result.preset = preset;
    return result;
  }

  VibrationNotificationType._();

  factory VibrationNotificationType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationNotificationType()..mergeFromBuffer(data, registry);
  factory VibrationNotificationType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationNotificationType()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VibrationNotificationType',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VibrationNotificationType.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'notificationType', protoName: 'notificationType', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'preset', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationNotificationType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationNotificationType copyWith(void Function(VibrationNotificationType) updates) =>
      super.copyWith((message) => updates(message as VibrationNotificationType)) as VibrationNotificationType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VibrationNotificationType() / VibrationNotificationType.new instead')
  static VibrationNotificationType create() => VibrationNotificationType._();
  static $pb.GeneratedMessage $_createMessage() => VibrationNotificationType._();
  @$core.override
  VibrationNotificationType createEmptyInstance() => VibrationNotificationType._();
  @$core.pragma('dart2js:noInline')
  static VibrationNotificationType getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VibrationNotificationType>(VibrationNotificationType.$_createMessage);
  static VibrationNotificationType? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get notificationType => $_getIZ(0);
  @$pb.TagNumber(1)
  set notificationType($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationType() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get preset => $_getIZ(1);
  @$pb.TagNumber(2)
  set preset($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreset() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreset() => $_clearField(2);
}

class VibrationTest extends $pb.GeneratedMessage {
  factory VibrationTest({
    $core.Iterable<Vibration>? vibration,
  }) {
    final result = VibrationTest._();
    if (vibration != null) result.vibration.addAll(vibration);
    return result;
  }

  VibrationTest._();

  factory VibrationTest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationTest()..mergeFromBuffer(data, registry);
  factory VibrationTest.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationTest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VibrationTest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VibrationTest.$_createMessage)
    ..pPM<Vibration>(1, _omitFieldNames ? '' : 'vibration', subBuilder: Vibration.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationTest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationTest copyWith(void Function(VibrationTest) updates) =>
      super.copyWith((message) => updates(message as VibrationTest)) as VibrationTest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VibrationTest() / VibrationTest.new instead')
  static VibrationTest create() => VibrationTest._();
  static $pb.GeneratedMessage $_createMessage() => VibrationTest._();
  @$core.override
  VibrationTest createEmptyInstance() => VibrationTest._();
  @$core.pragma('dart2js:noInline')
  static VibrationTest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VibrationTest>(VibrationTest.$_createMessage);
  static VibrationTest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Vibration> get vibration => $_getList(0);
}

/// reference VibratorError: response code: 0 OK, 1 NUMBER_LIMIT, 2 ID_NOT_EXIST
class VibrationPatternAck extends $pb.GeneratedMessage {
  factory VibrationPatternAck({
    $core.int? status,
  }) {
    final result = VibrationPatternAck._();
    if (status != null) result.status = status;
    return result;
  }

  VibrationPatternAck._();

  factory VibrationPatternAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationPatternAck()..mergeFromBuffer(data, registry);
  factory VibrationPatternAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationPatternAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VibrationPatternAck',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VibrationPatternAck.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'status', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationPatternAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationPatternAck copyWith(void Function(VibrationPatternAck) updates) =>
      super.copyWith((message) => updates(message as VibrationPatternAck)) as VibrationPatternAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VibrationPatternAck() / VibrationPatternAck.new instead')
  static VibrationPatternAck create() => VibrationPatternAck._();
  static $pb.GeneratedMessage $_createMessage() => VibrationPatternAck._();
  @$core.override
  VibrationPatternAck createEmptyInstance() => VibrationPatternAck._();
  @$core.pragma('dart2js:noInline')
  static VibrationPatternAck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VibrationPatternAck>(VibrationPatternAck.$_createMessage);
  static VibrationPatternAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get status => $_getIZ(0);
  @$pb.TagNumber(1)
  set status($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
}

/// reference Vibrator.Removal: delete stored patterns by id
class VibrationRemove extends $pb.GeneratedMessage {
  factory VibrationRemove({
    $core.Iterable<$core.int>? id,
  }) {
    final result = VibrationRemove._();
    if (id != null) result.id.addAll(id);
    return result;
  }

  VibrationRemove._();

  factory VibrationRemove.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationRemove()..mergeFromBuffer(data, registry);
  factory VibrationRemove.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VibrationRemove()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VibrationRemove',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: VibrationRemove.$_createMessage)
    ..p<$core.int>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.PU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationRemove clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VibrationRemove copyWith(void Function(VibrationRemove) updates) =>
      super.copyWith((message) => updates(message as VibrationRemove)) as VibrationRemove;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VibrationRemove() / VibrationRemove.new instead')
  static VibrationRemove create() => VibrationRemove._();
  static $pb.GeneratedMessage $_createMessage() => VibrationRemove._();
  @$core.override
  VibrationRemove createEmptyInstance() => VibrationRemove._();
  @$core.pragma('dart2js:noInline')
  static VibrationRemove getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VibrationRemove>(VibrationRemove.$_createMessage);
  static VibrationRemove? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get id => $_getList(0);
}

class Vibration extends $pb.GeneratedMessage {
  factory Vibration({
    $core.int? vibrate,
    $core.int? ms,
    $core.int? strength,
  }) {
    final result = Vibration._();
    if (vibrate != null) result.vibrate = vibrate;
    if (ms != null) result.ms = ms;
    if (strength != null) result.strength = strength;
    return result;
  }

  Vibration._();

  factory Vibration.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Vibration()..mergeFromBuffer(data, registry);
  factory Vibration.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Vibration()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Vibration',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'), createEmptyInstance: Vibration.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'vibrate', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'ms', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'strength', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vibration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vibration copyWith(void Function(Vibration) updates) =>
      super.copyWith((message) => updates(message as Vibration)) as Vibration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Vibration() / Vibration.new instead')
  static Vibration create() => Vibration._();
  static $pb.GeneratedMessage $_createMessage() => Vibration._();
  @$core.override
  Vibration createEmptyInstance() => Vibration._();
  @$core.pragma('dart2js:noInline')
  static Vibration getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Vibration>(Vibration.$_createMessage);
  static Vibration? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get vibrate => $_getIZ(0);
  @$pb.TagNumber(1)
  set vibrate($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVibrate() => $_has(0);
  @$pb.TagNumber(1)
  void clearVibrate() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get ms => $_getIZ(1);
  @$pb.TagNumber(2)
  set ms($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get strength => $_getIZ(2);
  @$pb.TagNumber(3)
  set strength($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStrength() => $_has(2);
  @$pb.TagNumber(3)
  void clearStrength() => $_clearField(3);
}

class DeviceActivityState extends $pb.GeneratedMessage {
  factory DeviceActivityState({
    $core.int? activityType,
    $core.int? currentActivityState,
  }) {
    final result = DeviceActivityState._();
    if (activityType != null) result.activityType = activityType;
    if (currentActivityState != null) result.currentActivityState = currentActivityState;
    return result;
  }

  DeviceActivityState._();

  factory DeviceActivityState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceActivityState()..mergeFromBuffer(data, registry);
  factory DeviceActivityState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceActivityState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceActivityState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DeviceActivityState.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'activityType', protoName: 'activityType', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'currentActivityState',
        protoName: 'currentActivityState', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceActivityState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceActivityState copyWith(void Function(DeviceActivityState) updates) =>
      super.copyWith((message) => updates(message as DeviceActivityState)) as DeviceActivityState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceActivityState() / DeviceActivityState.new instead')
  static DeviceActivityState create() => DeviceActivityState._();
  static $pb.GeneratedMessage $_createMessage() => DeviceActivityState._();
  @$core.override
  DeviceActivityState createEmptyInstance() => DeviceActivityState._();
  @$core.pragma('dart2js:noInline')
  static DeviceActivityState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceActivityState>(DeviceActivityState.$_createMessage);
  static DeviceActivityState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activityType => $_getIZ(0);
  @$pb.TagNumber(1)
  set activityType($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActivityType() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get currentActivityState => $_getIZ(1);
  @$pb.TagNumber(2)
  set currentActivityState($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrentActivityState() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrentActivityState() => $_clearField(2);
}

class BasicDeviceState extends $pb.GeneratedMessage {
  factory BasicDeviceState({
    $core.bool? isCharging,
    $core.int? batteryLevel,
    $core.bool? isWorn,
    $core.bool? isUserAsleep,
    DeviceActivityState? activityState,
  }) {
    final result = BasicDeviceState._();
    if (isCharging != null) result.isCharging = isCharging;
    if (batteryLevel != null) result.batteryLevel = batteryLevel;
    if (isWorn != null) result.isWorn = isWorn;
    if (isUserAsleep != null) result.isUserAsleep = isUserAsleep;
    if (activityState != null) result.activityState = activityState;
    return result;
  }

  BasicDeviceState._();

  factory BasicDeviceState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BasicDeviceState()..mergeFromBuffer(data, registry);
  factory BasicDeviceState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BasicDeviceState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'BasicDeviceState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: BasicDeviceState.$_createMessage)
    ..a<$core.bool>(1, _omitFieldNames ? '' : 'isCharging', $pb.PbFieldType.QB, protoName: 'isCharging')
    ..aI(2, _omitFieldNames ? '' : 'batteryLevel', protoName: 'batteryLevel', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.bool>(3, _omitFieldNames ? '' : 'isWorn', $pb.PbFieldType.QB, protoName: 'isWorn')
    ..a<$core.bool>(4, _omitFieldNames ? '' : 'isUserAsleep', $pb.PbFieldType.QB, protoName: 'isUserAsleep')
    ..aOM<DeviceActivityState>(5, _omitFieldNames ? '' : 'activityState',
        protoName: 'activityState', subBuilder: DeviceActivityState.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BasicDeviceState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BasicDeviceState copyWith(void Function(BasicDeviceState) updates) =>
      super.copyWith((message) => updates(message as BasicDeviceState)) as BasicDeviceState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BasicDeviceState() / BasicDeviceState.new instead')
  static BasicDeviceState create() => BasicDeviceState._();
  static $pb.GeneratedMessage $_createMessage() => BasicDeviceState._();
  @$core.override
  BasicDeviceState createEmptyInstance() => BasicDeviceState._();
  @$core.pragma('dart2js:noInline')
  static BasicDeviceState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BasicDeviceState>(BasicDeviceState.$_createMessage);
  static BasicDeviceState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isCharging => $_getBF(0);
  @$pb.TagNumber(1)
  set isCharging($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsCharging() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsCharging() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get batteryLevel => $_getIZ(1);
  @$pb.TagNumber(2)
  set batteryLevel($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBatteryLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearBatteryLevel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isWorn => $_getBF(2);
  @$pb.TagNumber(3)
  set isWorn($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsWorn() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsWorn() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isUserAsleep => $_getBF(3);
  @$pb.TagNumber(4)
  set isUserAsleep($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsUserAsleep() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsUserAsleep() => $_clearField(4);

  @$pb.TagNumber(5)
  DeviceActivityState get activityState => $_getN(4);
  @$pb.TagNumber(5)
  set activityState(DeviceActivityState value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasActivityState() => $_has(4);
  @$pb.TagNumber(5)
  void clearActivityState() => $_clearField(5);
  @$pb.TagNumber(5)
  DeviceActivityState ensureActivityState() => $_ensure(4);
}

class DeviceState extends $pb.GeneratedMessage {
  factory DeviceState({
    $core.int? chargingState,
    $core.int? wearingState,
    $core.int? sleepState,
    $core.int? warningState,
    DeviceActivityState? activityState,
  }) {
    final result = DeviceState._();
    if (chargingState != null) result.chargingState = chargingState;
    if (wearingState != null) result.wearingState = wearingState;
    if (sleepState != null) result.sleepState = sleepState;
    if (warningState != null) result.warningState = warningState;
    if (activityState != null) result.activityState = activityState;
    return result;
  }

  DeviceState._();

  factory DeviceState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceState()..mergeFromBuffer(data, registry);
  factory DeviceState.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'xiaomi'),
      createEmptyInstance: DeviceState.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'chargingState', protoName: 'chargingState', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'wearingState', protoName: 'wearingState', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'sleepState', protoName: 'sleepState', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'warningState', protoName: 'warningState', fieldType: $pb.PbFieldType.OU3)
    ..aOM<DeviceActivityState>(5, _omitFieldNames ? '' : 'activityState',
        protoName: 'activityState', subBuilder: DeviceActivityState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceState copyWith(void Function(DeviceState) updates) =>
      super.copyWith((message) => updates(message as DeviceState)) as DeviceState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceState() / DeviceState.new instead')
  static DeviceState create() => DeviceState._();
  static $pb.GeneratedMessage $_createMessage() => DeviceState._();
  @$core.override
  DeviceState createEmptyInstance() => DeviceState._();
  @$core.pragma('dart2js:noInline')
  static DeviceState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceState>(DeviceState.$_createMessage);
  static DeviceState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get chargingState => $_getIZ(0);
  @$pb.TagNumber(1)
  set chargingState($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChargingState() => $_has(0);
  @$pb.TagNumber(1)
  void clearChargingState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get wearingState => $_getIZ(1);
  @$pb.TagNumber(2)
  set wearingState($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWearingState() => $_has(1);
  @$pb.TagNumber(2)
  void clearWearingState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get sleepState => $_getIZ(2);
  @$pb.TagNumber(3)
  set sleepState($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSleepState() => $_has(2);
  @$pb.TagNumber(3)
  void clearSleepState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get warningState => $_getIZ(3);
  @$pb.TagNumber(4)
  set warningState($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWarningState() => $_has(3);
  @$pb.TagNumber(4)
  void clearWarningState() => $_clearField(4);

  @$pb.TagNumber(5)
  DeviceActivityState get activityState => $_getN(4);
  @$pb.TagNumber(5)
  set activityState(DeviceActivityState value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasActivityState() => $_has(4);
  @$pb.TagNumber(5)
  void clearActivityState() => $_clearField(5);
  @$pb.TagNumber(5)
  DeviceActivityState ensureActivityState() => $_ensure(4);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
