// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app/brand.dart';
import '../services/prefs.dart';
import '../services/updater.dart';

/// Only the Android and Windows builds update themselves.
bool get updatesSupported =>
    !Platform.environment.containsKey('FLUTTER_TEST') && (Platform.isAndroid || Platform.isWindows);

/// Looks for a newer release. With [silent], says nothing unless there is
/// one the user hasn't skipped.
Future<void> checkForUpdates(BuildContext context, AppPrefs prefs, {bool silent = false, Updater? updater}) async {
  final u = updater ?? Updater();
  final messenger = ScaffoldMessenger.maybeOf(context);
  ReleaseInfo? rel;
  try {
    rel = await u.latest();
  } on UpdateException catch (e) {
    if (!silent) messenger?.showSnackBar(SnackBar(content: Text(e.message)));
    return;
  } catch (e) {
    if (!silent) messenger?.showSnackBar(SnackBar(content: Text('No pude buscar actualizaciones: $e')));
    return;
  }
  if (!context.mounted) return;
  final platform = Theme.of(context).platform;
  if (rel == null || !u.isNewer(rel) || rel.assetFor(platform) == null) {
    if (!silent) messenger?.showSnackBar(const SnackBar(content: Text('Ya tienes la versión más nueva.')));
    return;
  }
  if (silent && prefs.skippedBuild == rel.build) return;
  final release = rel;
  final go = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Hay una versión nueva'),
      content: Text(
        '$appName ${release.version} está lista. Tienes la $appVersion.'
        '${platform == TargetPlatform.windows ? '\n\nLa app se cerrará un momento y se abrirá ya actualizada.' : '\n\nAndroid te pedirá confirmar la instalación.'}',
      ),
      actions: [
        TextButton(
          onPressed: () {
            prefs.skippedBuild = release.build;
            Navigator.pop(ctx, false);
          },
          child: const Text('Ahora no'),
        ),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Actualizar')),
      ],
    ),
  );
  if (go != true || !context.mounted) return;
  await _install(context, u, release, platform);
}

Future<void> _install(BuildContext context, Updater u, ReleaseInfo rel, TargetPlatform platform) async {
  final asset = rel.assetFor(platform)!;
  if (platform == TargetPlatform.android && !await Updater.canInstallApks()) {
    if (!context.mounted) return;
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Falta un permiso'),
        content: const Text(
          'Para instalar la actualización, Android necesita que permitas instalar apps desde $appName. '
          'Actívalo en la siguiente pantalla y vuelve a tocar Actualizar.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Abrir ajustes')),
        ],
      ),
    );
    if (open == true) await Updater.openInstallSettings();
    return;
  }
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
      await Updater.installWindowsZip(file);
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
