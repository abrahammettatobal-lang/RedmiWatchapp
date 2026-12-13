// SPDX-License-Identifier: AGPL-3.0-or-later
// New features that are not in Notify or Gadgetbridge. See docs/FUNCIONES_NUEVAS.md.

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import '../../app/session.dart';
import '../../core/services/install_service.dart';
import '../../domain/models.dart';
import '../../services/watch_api.dart';

class PcFeatures {
  PcFeatures({required this.session, required this.watch});
  final WatchSession session;
  final WatchApi watch;

  Timer? _tick;
  StreamSubscription<FileSystemEvent>? _devSub;
  Timer? _devDebounce;
  StreamSubscription<ConnectionPhase>? _phaseSub;
  int activeMinutes = 0;
  bool? _lastFocus;
  bool _wasReady = true;

  bool get _desktop => Platform.isWindows || Platform.isLinux || Platform.isMacOS;

  void start() {
    _phaseSub = watch.phase.listen(_onPhase);
    _tick = Timer.periodic(const Duration(minutes: 1), (_) => _everyMinute());
    _watchDevFolder();
  }

  void stop() {
    _tick?.cancel();
    _devSub?.cancel();
    _devDebounce?.cancel();
    _phaseSub?.cancel();
  }

  // 1. Lock the PC when the watch walks away (Bluetooth link lost).
  void _onPhase(ConnectionPhase p) {
    final ready = p == ConnectionPhase.ready;
    if (_wasReady &&
        !ready &&
        p != ConnectionPhase.connecting &&
        session.prefs.lockOnDisconnect &&
        (Platform.isWindows || Platform.isMacOS)) {
      session.system.lockComputer().catchError((Object _) {});
    }
    _wasReady = ready;
  }

  Future<void> _everyMinute() async {
    await _breakReminder();
    await _focusSync();
  }

  // 2. Break reminders from real keyboard and mouse activity on the PC.
  Future<void> _breakReminder() async {
    final limit = session.prefs.breakReminderMin;
    if (limit <= 0 || !_desktop) return;
    final idle = await session.system.idleSeconds().catchError((Object _) => 0);
    if (idle >= 300) {
      activeMinutes = 0; // a 5 minute pause counts as a break
      return;
    }
    if (idle < 120) activeMinutes++;
    if (activeMinutes >= limit) {
      activeMinutes = 0;
      await watch
          .nudge('Hora de un descanso', 'Llevas $limit minutos en la computadora. Levántate y estira un poco.')
          .catchError((Object _) {});
    }
  }

  // 3. Mirror the PC's Focus / Do Not Disturb onto the watch (experimental).
  Future<void> _focusSync() async {
    if (!session.prefs.syncFocusMode) return;
    final on = await session.system.focusModeOn().catchError((Object _) => false);
    if (on == _lastFocus) return;
    _lastFocus = on;
    await watch.setDnd(on).catchError((Object _) {});
  }

  // 4. Presenter remote: the watch's music buttons move slides.
  bool handleMediaCommand(MediaCommand c) {
    if (!session.prefs.presenterMode || !_desktop) return false;
    final key = switch (c) {
      MediaCommand.next || MediaCommand.volumeUp => 'Right',
      MediaCommand.previous || MediaCommand.volumeDown => 'Left',
      MediaCommand.play || MediaCommand.pause || MediaCommand.playPause => 'b', // blank screen in PowerPoint
    };
    session.system.sendKey(key).catchError((Object _) {});
    return true;
  }

  // 5. Quick-app developer loop: reinstall a .rpk every time it changes.
  void _watchDevFolder() {
    final folder = session.prefs.devWatchFolder;
    if (folder == null || !_desktop) return;
    final dir = Directory(folder);
    if (!dir.existsSync()) return;
    _devSub = dir.watch().listen((e) {
      if (!e.path.toLowerCase().endsWith('.rpk') || e.type == FileSystemEvent.delete) return;
      _devDebounce?.cancel();
      _devDebounce = Timer(const Duration(seconds: 2), () => reinstall(File(e.path)));
    });
  }

  StreamController<String> get devLog => session.devLog;

  Future<void> reinstall(File f) async {
    try {
      final bytes = await f.readAsBytes();
      final info = FileInspector.inspect(bytes, fileName: f.uri.pathSegments.last);
      devLog.add('Instalando ${info.name} ${info.version}…');
      await watch.install(bytes, InstallableKind.quickApp, fileName: f.uri.pathSegments.last).last;
      devLog.add('${info.name} instalada en el reloj.');
      await watch.nudge('App actualizada', '${info.name} ${info.version}').catchError((Object _) {});
    } catch (e) {
      devLog.add('Error: $e');
    }
  }
}

/// 6. Sends the PC clipboard to the watch as a notification.
Future<String?> sendClipboardToWatch(WatchApi watch) async {
  final data = await Clipboard.getData(Clipboard.kTextPlain);
  final text = data?.text?.trim() ?? '';
  if (text.isEmpty) return 'El portapapeles está vacío.';
  await watch.nudge('Portapapeles', text.length > 500 ? '${text.substring(0, 499)}…' : text);
  return null;
}
