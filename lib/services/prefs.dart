// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models.dart';
import 'weather/open_meteo.dart';

/// App-level preferences (not stored on the watch).
class AppPrefs {
  AppPrefs(SharedPreferences p) : _p = _SharedStore(p);

  /// Settings kept only in memory (tests, or a second device in one process).
  AppPrefs.memory([Map<String, Object> initial = const {}]) : _p = _MemoryStore(Map.of(initial));

  final _Store _p;

  static Future<AppPrefs> load() async => AppPrefs(await SharedPreferences.getInstance());

  /// Settings that belong to the phone (the hub). A PC panel shows and edits
  /// the phone's values; everything else is kept per device.
  static const sharedKeys = {
    'fwd_notif',
    'fwd_ongoing',
    'fwd_calls',
    'sync_media',
    'weather_place',
    'weather_interval',
    'quick_replies',
    'contacts',
    'hr_adaptive',
  };

  bool sharedKeysContains(String key) => sharedKeys.contains(key);

  /// Called after a setting changes ([value] is null when it was removed).
  void Function(String key, Object? value)? onChanged;

  void _changed(String key, Object? value) => onChanged?.call(key, value);
  void _setBool(String k, bool v) {
    _p.setBool(k, v);
    _changed(k, v);
  }

  void _setInt(String k, int v) {
    _p.setInt(k, v);
    _changed(k, v);
  }

  void _setString(String k, String v) {
    _p.setString(k, v);
    _changed(k, v);
  }

  void _setList(String k, List<String> v) {
    _p.setStringList(k, v);
    _changed(k, v);
  }

  void _remove(String k) {
    _p.remove(k);
    _changed(k, null);
  }

  /// The phone's shared settings, as sent to a PC panel.
  Map<String, Object?> exportShared() => {for (final k in sharedKeys) k: _p.get(k)};

  /// Applies one shared setting received from the other side, without
  /// calling [onChanged] (so it is not sent back).
  void applyShared(String key, Object? value) {
    if (!sharedKeys.contains(key)) return;
    switch (value) {
      case null:
        _p.remove(key);
      case bool v:
        _p.setBool(key, v);
      case int v:
        _p.setInt(key, v);
      case String v:
        _p.setString(key, v);
      case List<Object?> v:
        _p.setStringList(key, [for (final e in v) '$e']);
    }
  }

  void applyAllShared(Map<String, Object?> values) {
    for (final e in values.entries) {
      applyShared(e.key, e.value);
    }
  }

  /// Windows: the PC talks to the watch itself over Bluetooth, without the phone.
  bool get pcDirect => _p.getBool('pc_direct') ?? false;
  set pcDirect(bool v) => _setBool('pc_direct', v);

  /// Local-only keys: the PC's own notifications go to the watch through the phone.
  bool get forwardPcNotifications => _p.getBool('fwd_pc_notif') ?? true;
  set forwardPcNotifications(bool v) => _setBool('fwd_pc_notif', v);

  /// PC side: the watch shows and controls the PC's music instead of the phone's.
  bool get syncPcMedia => _p.getBool('sync_pc_media') ?? false;
  set syncPcMedia(bool v) => _setBool('sync_pc_media', v);

  /// PC side: answer the watch's "Claude" screen with Claude Code.
  bool get claudeEnabled => _p.getBool('claude_on') ?? false;
  set claudeEnabled(bool v) => _setBool('claude_on', v);

  /// PC side: where `claude` is, when the app does not find it.
  String? get claudePath => _p.getString('claude_path');
  set claudePath(String? v) =>
      v == null || v.trim().isEmpty ? _remove('claude_path') : _setString('claude_path', v.trim());

  String get claudeModel => _p.getString('claude_model') ?? 'sonnet';
  set claudeModel(String v) => _setString('claude_model', v);

  /// PC side: the phone this panel is paired with, and how to reach it.
  String? get hubHost => _p.getString('hub_host');
  set hubHost(String? v) => v == null ? _remove('hub_host') : _setString('hub_host', v);

  int get hubPort => _p.getInt('hub_port') ?? 47820;
  set hubPort(int v) => _setInt('hub_port', v);

  String? get hubName => _p.getString('hub_name');
  set hubName(String? v) => v == null ? _remove('hub_name') : _setString('hub_name', v);

  /// Minutes the watch's time is moved by hand (see WatchSettings.clockCorrectionMin).
  int get clockCorrection => _p.getInt('clock_correction') ?? 0;
  set clockCorrection(int v) => _setInt('clock_correction', v);

  /// Downloads and installs new releases from GitHub by itself.
  bool get autoUpdateCheck => _p.getBool('auto_update_check') ?? true;
  set autoUpdateCheck(bool v) => _setBool('auto_update_check', v);

  /// Phone side: lets PCs on the same network connect.
  /// Heart rate every 10 minutes at rest and every minute while moving; the
  /// app changes the watch's interval from the steps.
  bool get hrAdaptive => _p.getBool('hr_adaptive') ?? true;
  set hrAdaptive(bool v) => _setBool('hr_adaptive', v);

  bool get hubEnabled => _p.getBool('hub_enabled') ?? true;
  set hubEnabled(bool v) => _setBool('hub_enabled', v);

  bool get simulator => _p.getBool('simulator') ?? false;
  set simulator(bool v) => _setBool('simulator', v);

  bool get forwardNotifications => _p.getBool('fwd_notif') ?? true;
  set forwardNotifications(bool v) => _setBool('fwd_notif', v);

  bool get forwardOngoing => _p.getBool('fwd_ongoing') ?? false;
  set forwardOngoing(bool v) => _setBool('fwd_ongoing', v);

  /// Don't forward while the screen of this device is in use (avoids double buzz).
  bool get skipWhenActive => _p.getBool('skip_active') ?? false;
  set skipWhenActive(bool v) => _setBool('skip_active', v);

  bool get forwardCalls => _p.getBool('fwd_calls') ?? true;
  set forwardCalls(bool v) => _setBool('fwd_calls', v);

  bool get syncMedia => _p.getBool('sync_media') ?? true;
  set syncMedia(bool v) => _setBool('sync_media', v);

  GeoPlace? get weatherPlace {
    final s = _p.getString('weather_place');
    return s == null ? null : GeoPlace.fromJson(jsonDecode(s) as Map<String, Object?>);
  }

  set weatherPlace(GeoPlace? v) =>
      v == null ? _remove('weather_place') : _setString('weather_place', jsonEncode(v.toJson()));

  int get weatherIntervalMin => _p.getInt('weather_interval') ?? 60;
  set weatherIntervalMin(int v) => _setInt('weather_interval', v);

  List<String> get quickReplies =>
      _p.getStringList('quick_replies') ?? const ['Ahorita te marco', 'Voy en camino', 'Sí', 'No', 'Gracias'];
  set quickReplies(List<String> v) => _setList('quick_replies', v);

  // PC features
  bool get lockOnDisconnect => _p.getBool('lock_on_disc') ?? false;
  set lockOnDisconnect(bool v) => _setBool('lock_on_disc', v);

  int get breakReminderMin => _p.getInt('break_min') ?? 0; // 0 = off
  set breakReminderMin(int v) => _setInt('break_min', v);

  bool get syncFocusMode => _p.getBool('sync_focus') ?? false;
  set syncFocusMode(bool v) => _setBool('sync_focus', v);

  bool get presenterMode => _p.getBool('presenter') ?? false;
  set presenterMode(bool v) => _setBool('presenter', v);

  String? get devWatchFolder => _p.getString('dev_folder');
  set devWatchFolder(String? v) => v == null ? _remove('dev_folder') : _setString('dev_folder', v);

  bool get autostart => _p.getBool('autostart') ?? false;
  set autostart(bool v) => _setBool('autostart', v);

  String get contactsJson => _p.getString('contacts') ?? '[]';
  set contactsJson(String v) => _setString('contacts', v);

  /// Who wears the watch and the daily goals; null until filled in.
  UserProfile? get profile {
    final raw = _p.getString('profile');
    if (raw == null) return null;
    try {
      return UserProfile.fromJson((jsonDecode(raw) as Map).cast<String, Object?>());
    } on Object {
      return null;
    }
  }

  set profile(UserProfile? v) => v == null ? _remove('profile') : _setString('profile', jsonEncode(v.toJson()));
}

abstract class _Store {
  Object? get(String k);
  bool? getBool(String k);
  int? getInt(String k);
  String? getString(String k);
  List<String>? getStringList(String k);
  void setBool(String k, bool v);
  void setInt(String k, int v);
  void setString(String k, String v);
  void setStringList(String k, List<String> v);
  void remove(String k);
}

class _SharedStore implements _Store {
  _SharedStore(this.p);
  final SharedPreferences p;
  @override
  Object? get(String k) => p.get(k);
  @override
  bool? getBool(String k) => p.getBool(k);
  @override
  int? getInt(String k) => p.getInt(k);
  @override
  String? getString(String k) => p.getString(k);
  @override
  List<String>? getStringList(String k) => p.getStringList(k);
  @override
  void setBool(String k, bool v) => p.setBool(k, v);
  @override
  void setInt(String k, int v) => p.setInt(k, v);
  @override
  void setString(String k, String v) => p.setString(k, v);
  @override
  void setStringList(String k, List<String> v) => p.setStringList(k, v);
  @override
  void remove(String k) => p.remove(k);
}

class _MemoryStore implements _Store {
  _MemoryStore(this.m);
  final Map<String, Object> m;
  @override
  Object? get(String k) => m[k];
  @override
  bool? getBool(String k) => m[k] as bool?;
  @override
  int? getInt(String k) => m[k] as int?;
  @override
  String? getString(String k) => m[k] as String?;
  @override
  List<String>? getStringList(String k) => (m[k] as List?)?.cast<String>();
  @override
  void setBool(String k, bool v) => m[k] = v;
  @override
  void setInt(String k, int v) => m[k] = v;
  @override
  void setString(String k, String v) => m[k] = v;
  @override
  void setStringList(String k, List<String> v) => m[k] = List.of(v);
  @override
  void remove(String k) => m.remove(k);
}
