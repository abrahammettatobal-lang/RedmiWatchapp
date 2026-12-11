// METTA Watch — companion app for the Redmi Watch 6.
// Copyright (C) 2026 Abraham Metta
// SPDX-License-Identifier: AGPL-3.0-or-later

/// Plain domain models shared by every layer. They know nothing about the
/// wire protocol: the protocol layer maps protobuf messages to these.
library;

import 'dart:convert';

import 'package:collection/collection.dart';

enum ConnectionPhase { idle, scanning, connecting, authenticating, ready, failed }

enum TransportKind { ble, spp }

class DeviceInfo {
  final String model;
  final String firmware;
  final String serial;
  final String mac;
  const DeviceInfo({required this.model, required this.firmware, required this.serial, required this.mac});
}

class BatteryState {
  final int percent;
  final bool charging;
  const BatteryState(this.percent, {this.charging = false});
}

/// A notification to show on the watch.
class WatchNotification {
  final int id;
  final String appId;
  final String appName;
  final String title;
  final String body;
  final DateTime when;
  final List<String> quickReplies;
  const WatchNotification({
    required this.id,
    required this.appId,
    required this.appName,
    required this.title,
    required this.body,
    required this.when,
    this.quickReplies = const [],
  });
}

enum CallState { ringing, active, ended }

class IncomingCall {
  final String number;
  final String? contactName;
  final CallState state;
  const IncomingCall(this.number, {this.contactName, this.state = CallState.ringing});
}

class Alarm {
  final int id;
  final int hour;
  final int minute;
  final bool enabled;
  final bool smart;

  /// Bit 0 = Monday ... bit 6 = Sunday. 0 means "once".
  final int repeatMask;
  final String label;

  const Alarm({
    required this.id,
    required this.hour,
    required this.minute,
    this.enabled = true,
    this.smart = false,
    this.repeatMask = 0,
    this.label = '',
  });

  Alarm copyWith({int? hour, int? minute, bool? enabled, bool? smart, int? repeatMask, String? label}) => Alarm(
    id: id,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    enabled: enabled ?? this.enabled,
    smart: smart ?? this.smart,
    repeatMask: repeatMask ?? this.repeatMask,
    label: label ?? this.label,
  );

  bool repeatsOn(int weekday) => repeatMask & (1 << (weekday - 1)) != 0;

  @override
  bool operator ==(Object other) =>
      other is Alarm &&
      other.id == id &&
      other.hour == hour &&
      other.minute == minute &&
      other.enabled == enabled &&
      other.smart == smart &&
      other.repeatMask == repeatMask &&
      other.label == label;

  @override
  int get hashCode => Object.hash(id, hour, minute, enabled, smart, repeatMask, label);
}

class WorldClock {
  final String id;
  final String label;
  final String timeZone; // IANA name, e.g. America/New_York
  const WorldClock(this.id, this.label, this.timeZone);
}

enum WeatherCondition { clear, partlyCloudy, cloudy, fog, drizzle, rain, snow, storm, unknown }

class DailyForecast {
  final DateTime date;
  final double minC;
  final double maxC;
  final WeatherCondition condition;
  const DailyForecast(this.date, this.minC, this.maxC, this.condition);
}

class WeatherReport {
  final String location;
  final DateTime updated;
  final double temperatureC;
  final double feelsLikeC;
  final int humidity;
  final double windKmh;
  final int uvIndex;
  final WeatherCondition condition;
  final List<DailyForecast> daily;
  const WeatherReport({
    required this.location,
    required this.updated,
    required this.temperatureC,
    required this.feelsLikeC,
    required this.humidity,
    required this.windKmh,
    required this.uvIndex,
    required this.condition,
    required this.daily,
  });
}

enum PlaybackState { stopped, playing, paused }

class MediaInfo {
  final String title;
  final String artist;
  final String album;
  final PlaybackState state;
  final Duration position;
  final Duration duration;
  final int volume; // 0..100
  const MediaInfo({
    this.title = '',
    this.artist = '',
    this.album = '',
    this.state = PlaybackState.stopped,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.volume = 50,
  });
}

enum MediaCommand { play, pause, playPause, next, previous, volumeUp, volumeDown }

/// One minute of activity as reported by the watch.
class ActivitySample {
  final DateTime time;
  final int steps;
  final int? heartRate;
  final int? spo2;
  final int? stress;
  final double calories;
  const ActivitySample({required this.time, this.steps = 0, this.heartRate, this.spo2, this.stress, this.calories = 0});
}

enum SleepStage { awake, light, deep, rem }

class SleepSegment {
  final DateTime start;
  final DateTime end;
  final SleepStage stage;
  const SleepSegment(this.start, this.end, this.stage);
  Duration get duration => end.difference(start);
}

class Workout {
  final String id;
  final String type;
  final DateTime start;
  final DateTime end;
  final int calories;
  final double? distanceKm;
  final int? avgHeartRate;
  final List<GpsPoint> track;
  const Workout({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    required this.calories,
    this.distanceKm,
    this.avgHeartRate,
    this.track = const [],
  });
}

class GpsPoint {
  final DateTime time;
  final double lat;
  final double lon;
  final double? altitude;
  const GpsPoint(this.time, this.lat, this.lon, {this.altitude});
}

/// The day's totals as the watch itself counts them (the numbers on its face).
/// [day] is the watch's local date at midnight, in UTC fields.
class DailyTotals {
  final DateTime day;
  final int? steps;
  final int? calories;
  final int? activeCalories;
  final int? restingHr;
  final int? maxHr;
  final int? minHr;
  final int? avgHr;
  final int? avgStress;
  final int? avgSpo2;
  final int? standingHours;
  const DailyTotals({
    required this.day,
    this.steps,
    this.calories,
    this.activeCalories,
    this.restingHr,
    this.maxHr,
    this.minHr,
    this.avgHr,
    this.avgStress,
    this.avgSpo2,
    this.standingHours,
  });

  /// Calories as the watch shows them: the day's total, or the active part when
  /// the total is missing.
  int? get shownCalories => calories ?? activeCalories;

  static String dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  String get key => dayKey(day);
}

class HealthBatch {
  final List<ActivitySample> samples;
  final List<SleepSegment> sleep;
  final List<Workout> workouts;
  final List<DailyTotals> totals;
  const HealthBatch({this.samples = const [], this.sleep = const [], this.workouts = const [], this.totals = const []});
  bool get isEmpty => samples.isEmpty && sleep.isEmpty && workouts.isEmpty && totals.isEmpty;
}

enum InstallableKind { quickApp, watchface, firmware }

class InstalledApp {
  final String packageName;
  final String name;
  final String version;
  final InstallableKind kind;
  final bool removable;
  const InstalledApp(this.packageName, this.name, this.version, this.kind, {this.removable = true});
}

class InstallProgress {
  final int sentBytes;
  final int totalBytes;
  final String stage;
  const InstallProgress(this.sentBytes, this.totalBytes, this.stage);
  double get fraction => totalBytes == 0 ? 0 : sentBytes / totalBytes;
}

class CalendarEntry {
  final String id;
  final String title;
  final DateTime start;
  final DateTime end;
  final String location;
  final bool allDay;
  const CalendarEntry(this.id, this.title, this.start, this.end, {this.location = '', this.allDay = false});
}

class WatchContact {
  final String name;
  final String number;
  const WatchContact(this.name, this.number);

  @override
  bool operator ==(Object other) => other is WatchContact && other.name == name && other.number == number;
  @override
  int get hashCode => Object.hash(name, number);
}

/// Watch settings that the protocol can read and write. Each value is nullable:
/// null means "the watch did not report it".
class WatchSettings {
  final bool? use24h;
  final String? language;
  final int? stepGoal;
  final int? calorieGoal;
  final bool? heartRateMonitoring;
  final int? heartRateIntervalMin;
  final bool? spo2Monitoring;
  final bool? stressMonitoring;
  final bool? alwaysOnDisplay;
  final bool? wristLift;
  final bool? sedentaryReminder;
  const WatchSettings({
    this.use24h,
    this.language,
    this.stepGoal,
    this.calorieGoal,
    this.heartRateMonitoring,
    this.heartRateIntervalMin,
    this.spo2Monitoring,
    this.stressMonitoring,
    this.alwaysOnDisplay,
    this.wristLift,
    this.sedentaryReminder,
  });

  WatchSettings merge(WatchSettings o) => WatchSettings(
    use24h: o.use24h ?? use24h,
    language: o.language ?? language,
    stepGoal: o.stepGoal ?? stepGoal,
    calorieGoal: o.calorieGoal ?? calorieGoal,
    heartRateMonitoring: o.heartRateMonitoring ?? heartRateMonitoring,
    heartRateIntervalMin: o.heartRateIntervalMin ?? heartRateIntervalMin,
    spo2Monitoring: o.spo2Monitoring ?? spo2Monitoring,
    stressMonitoring: o.stressMonitoring ?? stressMonitoring,
    alwaysOnDisplay: o.alwaysOnDisplay ?? alwaysOnDisplay,
    wristLift: o.wristLift ?? wristLift,
    sedentaryReminder: o.sedentaryReminder ?? sedentaryReminder,
  );
}

/// Today's totals as the watch shows them on its own screen, read live.
class LiveStats {
  const LiveStats({
    required this.time,
    required this.steps,
    required this.calories,
    this.heartRate,
    this.standingHours,
  });

  /// When the watch sent these numbers.
  final DateTime time;

  /// Steps since midnight, the same number as on the watch face.
  final int steps;
  final int calories;

  /// Null when the watch has no current reading.
  final int? heartRate;
  final int? standingHours;

  bool isToday(DateTime now) => time.year == now.year && time.month == now.month && time.day == now.day;
}

/// Things the watch tells us without being asked.
sealed class WatchEvent {
  const WatchEvent();
}

class FindPhoneRequested extends WatchEvent {
  final bool start;
  const FindPhoneRequested(this.start);
}

class MediaCommandFromWatch extends WatchEvent {
  final MediaCommand command;
  const MediaCommandFromWatch(this.command);
}

class CallActionFromWatch extends WatchEvent {
  final bool accept; // false = reject
  final bool mute;
  const CallActionFromWatch({this.accept = false, this.mute = false});
}

class NotificationReplyFromWatch extends WatchEvent {
  final int notificationId;
  final String text;
  const NotificationReplyFromWatch(this.notificationId, this.text);
}

class NotificationDismissedOnWatch extends WatchEvent {
  final int notificationId;
  const NotificationDismissedOnWatch(this.notificationId);
}

class BatteryChanged extends WatchEvent {
  final BatteryState battery;
  const BatteryChanged(this.battery);
}

class WearStateChanged extends WatchEvent {
  final bool onWrist;
  const WearStateChanged(this.onWrist);
}

class LiveStatsChanged extends WatchEvent {
  final LiveStats stats;
  const LiveStatsChanged(this.stats);
}

class HealthDataAvailable extends WatchEvent {
  const HealthDataAvailable();
}

class SilentModeFromWatch extends WatchEvent {
  final bool silent;
  const SilentModeFromWatch(this.silent);
}

/// The watch asked us to text [number] (canned reply to a call).
class SmsReplyFromWatch extends WatchEvent {
  final String number;
  final String text;
  const SmsReplyFromWatch(this.number, this.text);
}

class OpenOnPhoneRequested extends WatchEvent {
  final int notificationId;
  const OpenOnPhoneRequested(this.notificationId);
}

/// The watch wants fresh weather.
class WeatherRequested extends WatchEvent {
  const WeatherRequested();
}

/// The watch wants the current song.
class MediaInfoRequested extends WatchEvent {
  const MediaInfoRequested();
}

/// The watch asks who owns [number] (incoming call screen).
class ContactLookupRequested extends WatchEvent {
  final String number;
  const ContactLookupRequested(this.number);
}

class SleepStateChanged extends WatchEvent {
  final bool asleep;
  const SleepStateChanged(this.asleep);
}

/// Weekday labels used by the alarm editor (Monday first).
const weekdayShortEs = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

int maskFromWeekdays(Iterable<int> weekdays) => weekdays.fold(0, (m, d) => m | (1 << (d - 1)));

List<int> weekdaysFromMask(int mask) => [
  for (var d = 1; d <= 7; d++)
    if (mask & (1 << (d - 1)) != 0) d,
];

bool sameContacts(List<WatchContact> a, List<WatchContact> b) => const ListEquality<WatchContact>().equals(a, b);

/// Contacts are kept as JSON in the app settings: [{"n": name, "t": number}].
List<WatchContact> decodeContacts(String json) {
  try {
    final list = jsonDecode(json) as List<Object?>;
    return [
      for (final e in list.whereType<Map<String, Object?>>())
        WatchContact((e['n'] as String?) ?? '', (e['t'] as String?) ?? ''),
    ].where((c) => c.number.isNotEmpty).toList();
  } catch (_) {
    return const [];
  }
}

String encodeContacts(List<WatchContact> contacts) => jsonEncode([
  for (final c in contacts) {'n': c.name, 't': c.number},
]);
