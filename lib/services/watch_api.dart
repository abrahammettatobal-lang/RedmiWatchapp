// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:typed_data';

import '../domain/models.dart';

/// Everything the app can ask of a watch. The UI and feature controllers only
/// talk to this interface, so they work the same with the real Xiaomi
/// protocol, with the simulator, and in tests.
abstract class WatchApi {
  /// Connects and authenticates. Throws [WatchException] on failure.
  Future<void> connect();
  Future<void> disconnect();

  Stream<ConnectionPhase> get phase;
  Stream<WatchEvent> get events;

  Future<DeviceInfo> deviceInfo();
  Future<BatteryState> battery();
  Future<void> syncTime(DateTime now, String timeZone);

  // Notifications and calls
  Future<void> showNotification(WatchNotification n);
  Future<void> removeNotification(int id);
  Future<void> showCall(IncomingCall call);

  // Find
  Future<void> findWatch(bool start);

  // Alarms and clocks
  Future<List<Alarm>> alarms();
  Future<void> saveAlarm(Alarm alarm);
  Future<void> deleteAlarm(int id);
  Future<List<WorldClock>> worldClocks();

  // Reminders
  Future<List<WatchReminder>> reminders();

  /// Creates the reminder when its id is 0, edits it otherwise.
  Future<void> saveReminder(WatchReminder reminder);
  Future<void> deleteReminder(int id);
  Future<void> setWorldClocks(List<WorldClock> clocks);

  // Weather and music
  Future<void> sendWeather(WeatherReport report);
  Future<void> sendMedia(MediaInfo info);

  // Health
  Future<HealthBatch> fetchHealth({DateTime? since});

  // Apps and watchfaces
  Future<List<InstalledApp>> installedApps();
  Stream<InstallProgress> install(Uint8List file, InstallableKind kind, {String? fileName});
  Future<void> uninstall(String packageName);
  Future<void> setActiveWatchface(String packageName);

  // Calendar and contacts
  Future<void> setCalendar(List<CalendarEntry> events);
  Future<void> setContacts(List<WatchContact> contacts);

  // Settings
  Future<WatchSettings> settings();
  Future<void> updateSettings(WatchSettings changes);

  /// Short vibration with a text, used by PC features (focus, breaks, etc.).
  Future<void> nudge(String title, String body);

  /// The canned replies the watch offers for notifications.
  Future<void> setCannedReplies(List<String> replies);

  /// Sends a message to a quick app on the watch. [open] brings the app up
  /// even when it was in use a moment ago.
  Future<void> sendAppMessage(String packageName, Uint8List payload, {bool open = false});

  /// Turns the watch's Do Not Disturb on or off.
  Future<void> setDnd(bool on);
}

class WatchException implements Exception {
  final String message;
  final Object? cause;
  const WatchException(this.message, [this.cause]);
  @override
  String toString() => 'WatchException: $message${cause == null ? '' : ' ($cause)'}';
}

/// Thrown by the real protocol for a feature it does not implement yet.
class NotSupportedYet extends WatchException {
  const NotSupportedYet(String feature) : super('Todavía no disponible: $feature');
}
