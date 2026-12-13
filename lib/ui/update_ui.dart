// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app/brand.dart';
import '../services/prefs.dart';
import '../services/updater.dart';

/// Only the Android and Windows builds update themselves.
bool get updatesSupported =>
    !Platform.environment.containsKey('FLUTTER_TEST') && (Platform.isAndroid || Platform.isWindows);

/// When automatic updates last looked, so a resume doesn't ask GitHub every time.
DateTime? _lastAutoCheck;
bool _autoUpdating = false;

/// Updates by itself: looks for a newer release and, if there is one,
/// downloads and installs it with no questions. Runs when the app opens and
/// when it comes back to the screen, at most every two hours.
Future<void> autoUpdate(BuildContext context, {Updater? updater}) async {
  final now = DateTime.now();
  if (_autoUpdating || (_lastAutoCheck != null && now.difference(_lastAutoCheck!) < const Duration(hours: 2))) {
    return;
  }
  _autoUpdating = true;
  _lastAutoCheck = now;
  final u = updater ?? Updater();
  final platform = Theme.of(context).platform;
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    final rel = await u.latest();
    final asset = rel?.assetFor(platform, packaged: Updater.runsAsMsix);
    if (rel == null || asset == null || !u.isNewer(rel)) return;
    if (platform != TargetPlatform.android) {
      // Don't close the app again and again for a version that didn't install.
      final failed = await Updater.lastFailedWindowsUpdate();
      if (failed != null && failed.$1 >= rel.build) {
        messenger?.showSnackBar(
          SnackBar(
            content: Text(
              'La ${rel.version} no se pudo instalar sola (${failed.$2}). '
              'Pruébalo desde Ajustes > Buscar actualizaciones.',
            ),
          ),
        );
        return;
      }
    }
    messenger?.showSnackBar(SnackBar(content: Text('Actualizando $appName a la ${rel.version}…')));
    final file = await u.download(asset, await Updater.downloadDir());
    if (platform == TargetPlatform.android) {
      await Updater.installApk(file);
    } else {
      await Updater.runWindowsUpdate(file, build: rel.build);
      exit(0);
    }
  } catch (_) {
    // Tries again on the next check; the Ajustes button shows the reason.
    _lastAutoCheck = null;
  } finally {
    _autoUpdating = false;
  }
}

/// Looks for a newer release when the user asks, and installs it.
Future<void> checkForUpdates(BuildContext context, AppPrefs prefs, {Updater? updater}) async {
  final u = updater ?? Updater();
  final messenger = ScaffoldMessenger.maybeOf(context);
  ReleaseInfo? rel;
  try {
    rel = await u.latest();
  } on UpdateException catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text(e.message)));
    return;
  } catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text('No pude buscar actualizaciones: $e')));
    return;
  }
  if (!context.mounted) return;
  final platform = Theme.of(context).platform;
  if (rel == null || !u.isNewer(rel) || rel.assetFor(platform, packaged: Updater.runsAsMsix) == null) {
    final err = platform == TargetPlatform.android ? await Updater.lastError() : null;
    messenger?.showSnackBar(
      SnackBar(
        content: Text(err == null ? 'Ya tienes la versión más nueva.' : 'Ya tienes la más nueva. Último error: $err'),
      ),
    );
    return;
  }
  await _install(context, u, rel, platform);
}

Future<void> _install(BuildContext context, Updater u, ReleaseInfo rel, TargetPlatform platform) async {
  if (platform != TargetPlatform.android) await Updater.clearFailedWindowsUpdate();
  if (!context.mounted) return;
  final asset = rel.assetFor(platform, packaged: Updater.runsAsMsix)!;
  if (!context.mounted) return;
  final progress = ValueNotifier<double?>(null);
  final nav = Navigator.of(context, rootNavigator: true);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: const Text('Descargando actualización'),
      content: ValueListenableBuilder<double?>(
        valueListenable: progress,
        builder: (_, v, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LinearProgressIndicator(value: v),
            const SizedBox(height: 12),
            Text(v == null ? 'Empezando…' : '${(v * 100).round()} %'),
          ],
        ),
      ),
    ),
  );
  try {
    final file = await u.download(asset, await Updater.downloadDir(), onProgress: (p) => progress.value = p);
    if (platform == TargetPlatform.android) {
      nav.pop();
      await Updater.installApk(file);
    } else {
      await Updater.runWindowsUpdate(file, build: rel.build);
      exit(0);
    }
  } catch (e) {
    nav.pop();
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('No se pudo actualizar'),
        content: Text(e is UpdateException ? e.message : '$e'),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cerrar'))],
      ),
    );
  } finally {
    progress.dispose();
  }
}
