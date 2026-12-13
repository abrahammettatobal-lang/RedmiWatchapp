// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiSystemService.java), AGPL-3.0-or-later.

import 'dart:async';

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_common.pb.dart';
import '../protocol/gen/xiaomi/wear_system.pb.dart' hide DeviceInfo;
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class SystemService extends WatchService {
  SystemService(super.link, super.events);

  static const cmdBattery = 1;
  static const cmdDeviceInfo = 2;
  static const cmdClock = 3;
  static const cmdFirmwareInstall = 5;
  static const cmdLanguage = 6;
  static const cmdCameraRemoteGet = 7;
  static const cmdCameraRemoteSet = 8;
  static const cmdMiscSettingSet = 15;
  static const cmdFindPhone = 17;
  static const cmdFindWatch = 18;
  static const cmdDndModeSet = 23;
  static const cmdMiscSettingSetFromBand = 42;
  static const cmdSilentModeGet = 43;
  static const cmdSilentModeSetFromPhone = 44;
  static const cmdSilentModeSetFromWatch = 45;
  static const cmdDeviceStateGet = 78;
  static const cmdDeviceState = 79;

  @override
  int get commandType => CommandType.system;

  DeviceInfo? _info;
  BatteryState? _battery;
  bool? _worn;
  bool? _asleep;
  bool _charging = false;
  bool phoneSilent = false;
  final _infoWaiters = <Completer<DeviceInfo>>[];
  final _batteryWaiters = <Completer<BatteryState>>[];
  Timer? _poll;

  /// How often to ask for the battery level when the watch says nothing.
  Duration batteryPoll = const Duration(minutes: 15);

  DeviceInfo? get cachedInfo => _info;
  BatteryState? get cachedBattery => _battery;
  bool? get worn => _worn;

  /// Called when the watch confirms a firmware install request.
  void Function(int status)? onFirmwareInstallResponse;

  @override
  void initialize() {
    _worn = null;
    _asleep = null;
    send(cmdDeviceInfo);
    send(cmdDeviceStateGet);
    send(cmdBattery);
    _rearm();
  }

  void dispose() => _poll?.cancel();

  void _rearm() {
    _poll?.cancel();
    _poll = Timer.periodic(batteryPoll, (_) => send(cmdBattery));
  }

  Future<DeviceInfo> deviceInfo() {
    if (_info != null) return Future.value(_info);
    final c = Completer<DeviceInfo>();
    _infoWaiters.add(c);
    send(cmdDeviceInfo);
    return c.future.timeout(const Duration(seconds: 10));
  }

  Future<BatteryState> battery() {
    final c = Completer<BatteryState>();
    _batteryWaiters.add(c);
    send(cmdBattery);
    return c.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        final b = _battery;
        if (b == null) throw TimeoutException('Sin respuesta de batería');
        return b;
      },
    );
  }

  /// [offsetMinutes] is the phone's offset from UTC; without it Dart's own
  /// local offset is used. The date and time fields are the local wall clock
  /// for that offset, built from the UTC instant.
  /// [correctionMinutes] moves only the date and time fields, for a watch
  /// that the user corrected by hand.
  static Command buildClock(
    DateTime now,
    String timeZone, {
    bool use24h = true,
    int? offsetMinutes,
    int correctionMinutes = 0,
  }) {
    final off = offsetMinutes ?? now.timeZoneOffset.inMinutes;
    final t = now.toUtc().add(Duration(minutes: off + correctionMinutes));
    return Command(
      type: CommandType.system,
      subtype: cmdClock,
      system: System(
        clock: Clock(
          date: Date(year: t.year, month: t.month, day: t.day),
          time: Time(hour: t.hour, minute: t.minute, second: t.second, millisecond: t.millisecond),
          // Dart folds DST into the offset, so dstOffset stays 0 and the
          // zone offset already includes it.
          timezone: TimeZone(zoneOffset: off ~/ 15, dstOffset: 0, name: timeZone),
          isNot24hour: !use24h,
        ),
      ),
    );
  }

  void setTime(DateTime now, String timeZone, {bool use24h = true, int? offsetMinutes, int correctionMinutes = 0}) {
    final c = buildClock(
      now,
      timeZone,
      use24h: use24h,
      offsetMinutes: offsetMinutes,
      correctionMinutes: correctionMinutes,
    );
    final fix = correctionMinutes == 0
        ? ''
        : ', corregida a mano ${correctionMinutes > 0 ? '+' : ''}$correctionMinutes min';
    link.log.info('Le mandé la hora al reloj: ${describeClock(c.system.clock)}$fix');
    link.sendCommand(c);
  }

  static String describeClock(Clock c) {
    String two(int v) => v.toString().padLeft(2, '0');
    final off = c.timezone.zoneOffset * 15;
    final sign = off < 0 ? '-' : '+';
    final h = off.abs() ~/ 60, m = off.abs() % 60;
    return '${two(c.time.hour)}:${two(c.time.minute)} del ${two(c.date.day)}/${two(c.date.month)}, '
        'zona ${c.timezone.name} (UTC$sign$h${m == 0 ? '' : ':${two(m)}'})';
  }

  /// [code] like es_mx or en_us.
  void setLanguage(String code) =>
      send(cmdLanguage, (c) => c.system = System(language: Language(code: code.toLowerCase())));

  void findWatch(bool start) => send(cmdFindWatch, (c) => c.system = System(findDevice: start ? 0 : 1));

  /// Stops the "find phone" screen on the watch once the phone was found.
  void stopFindPhoneOnWatch() => send(cmdFindPhone, (c) => c.system = System(findDevice: 1));

  void sendPhoneSilentMode(bool silent) {
    phoneSilent = silent;
    send(
      cmdSilentModeSetFromPhone,
      (c) => c.system = System(
        phoneSilentModeSet: PhoneSilentModeSet(phoneSilentMode: PhoneSilentMode(silent: silent)),
      ),
    );
  }

  void setCameraRemote(bool enabled) =>
      send(cmdCameraRemoteSet, (c) => c.system = System(camera: Camera(enabled: enabled)));

  /// 0 wrist, 1 pendant, 2 necklace.
  void setWearMode(int mode) => send(
    cmdMiscSettingSet,
    (c) => c.system = System(
      miscSettingSet: MiscSettingSet(wearingMode: WearingMode(mode: mode)),
    ),
  );

  void requestFirmwareInstall(FirmwareInstallRequest req) =>
      send(cmdFirmwareInstall, (c) => c.system = System(firmwareInstallRequest: req));

  /// Experimental: Gadgetbridge only sees the watch acknowledge subtype 23,
  /// it never sends it. Used by the focus-sync feature; untested on a real
  /// Redmi Watch 6.
  void setWatchDnd(bool on) =>
      send(cmdDndModeSet, (c) => c.system = System(dndStatus: DoNotDisturb(status: on ? 0 : 2)));

  /// Turn the screen on when a notification arrives, and only when worn.
  void setNotificationScreen({bool? wakeScreen, bool? onlyWhenWorn}) => send(
    cmdMiscSettingSet,
    (c) => c.system = System(
      miscSettingSet: MiscSettingSet(
        miscNotificationSettings: MiscNotificationSettings(
          wakeScreen: wakeScreen == null ? 0 : (wakeScreen ? 1 : 2),
          onlyWhenWorn: onlyWhenWorn == null ? null : (onlyWhenWorn ? 1 : 2),
        ),
      ),
    ),
  );

  /// Harmless command that wakes an idle link.
  void wake() => send(cmdBattery);

  @override
  void handle(Command cmd) {
    final s = cmd.system;
    switch (cmd.subtype) {
      case cmdDeviceInfo:
        final d = s.deviceInfo;
        _info = DeviceInfo(model: d.model, firmware: d.firmware, serial: d.serialNumber, mac: '');
        for (final w in _infoWaiters) {
          if (!w.isCompleted) w.complete(_info);
        }
        _infoWaiters.clear();
      case cmdBattery:
        final b = s.power.battery;
        if (b.hasState()) _charging = b.state == 1;
        _setBattery(BatteryState(b.level, charging: _charging));
      case cmdFindPhone:
        if (cmd.hasSystem()) emit(FindPhoneRequested(s.findDevice == 0));
      case cmdSilentModeGet:
        sendPhoneSilentMode(phoneSilent);
      case cmdSilentModeSetFromWatch:
        emit(SilentModeFromWatch(s.phoneSilentModeSet.phoneSilentMode.silent));
      case cmdDeviceStateGet:
        if (!s.hasBasicDeviceState()) {
          send(cmdBattery);
          return;
        }
        final st = s.basicDeviceState;
        _charging = st.isCharging;
        if (st.hasBatteryLevel()) {
          _setBattery(BatteryState(st.batteryLevel, charging: _charging));
        } else {
          send(cmdBattery);
        }
        _setWorn(st.isWorn);
        _setAsleep(st.isUserAsleep);
      case cmdDeviceState:
        if (!s.hasDeviceState()) {
          send(cmdBattery);
          return;
        }
        final st = s.deviceState;
        if (st.hasWearingState() && (st.wearingState == 1 || st.wearingState == 2)) _setWorn(st.wearingState == 1);
        if (st.hasChargingState()) _charging = st.chargingState == 1;
        if (st.hasSleepState() && (st.sleepState == 1 || st.sleepState == 2)) _setAsleep(st.sleepState == 1);
        send(cmdBattery);
      case cmdFirmwareInstall:
        onFirmwareInstallResponse?.call(s.firmwareInstallResponse.status);
      default:
        break; // acks and settings we do not track
    }
  }

  void _setBattery(BatteryState b) {
    _battery = b;
    emit(BatteryChanged(b));
    for (final w in _batteryWaiters) {
      if (!w.isCompleted) w.complete(b);
    }
    _batteryWaiters.clear();
    _rearm();
  }

  void _setWorn(bool worn) {
    if (_worn != null && _worn != worn) emit(WearStateChanged(worn));
    _worn = worn;
  }

  void _setAsleep(bool asleep) {
    if (_asleep != null && _asleep != asleep) emit(SleepStateChanged(asleep));
    _asleep = asleep;
  }
}
