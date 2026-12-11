// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../app/brand.dart';
import '../app/session.dart';
import '../services/watch_api.dart';
import 'app.dart';

/// Scrollable page with a title, used by every screen.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.title, required this.children, this.actions = const []});
  final String title;
  final List<Widget> children;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: Theme.of(context).textTheme.headlineSmall)),
              ...actions,
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class Section extends StatelessWidget {
  const Section({super.key, required this.title, required this.children, this.subtitle});
  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(title, style: Theme.of(context).textTheme.titleMedium),
              subtitle: subtitle == null ? null : Text(subtitle!),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Shown instead of a feature when the watch is not connected.
class NeedsWatch extends StatelessWidget {
  const NeedsWatch({super.key});
  @override
  Widget build(BuildContext context) {
    final s = SessionScope.of(context);
    return ListTile(
      leading: const Icon(Icons.bluetooth_disabled),
      title: const Text('El reloj no está conectado'),
      subtitle: Text(s.state.error ?? 'Acércalo y asegúrate de que el Bluetooth esté encendido.'),
      trailing: TextButton(onPressed: s.connect, child: const Text('Reintentar')),
    );
  }
}

/// Runs [action] and shows the result or the error in a snackbar.
Future<void> runWithFeedback(BuildContext context, Future<void> Function() action, {String? done}) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    if (done != null) messenger.showSnackBar(SnackBar(content: Text(done)));
  } on WatchException catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.message)));
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Algo falló: $e')));
  }
}

extension SessionX on BuildContext {
  WatchSession get session => SessionScope.of(this);
}

/// A file the user picked: its name and bytes.
typedef PickedFile = ({String name, String? path, Uint8List bytes});

Future<PickedFile?> pickOneFile({List<String>? extensions, String? title}) async {
  final files = await FilePicker.pickFiles(
    dialogTitle: title,
    type: extensions == null ? FileType.any : FileType.custom,
    allowedExtensions: extensions,
  );
  if (files.isEmpty) return null;
  final f = files.first;
  return (name: f.name, path: f.path, bytes: await f.readAsBytes());
}

/// Asks where to save and writes the bytes. Returns false if the user cancelled.
Future<bool> saveBytes(String fileName, Uint8List bytes, {String mime = 'application/octet-stream'}) async {
  final uri = await FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: mime);
  return uri != null;
}

Future<void> saveText(BuildContext context, String fileName, String text, String mime) async {
  try {
    final ok = await saveBytes(fileName, Uint8List.fromList(utf8.encode(text)), mime: mime);
    if (ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Guardé $fileName')));
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No pude guardar: $e')));
    }
  }
}

/// The Zinarix "Z" on its black tile.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 40});
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    brandMark,
    width: size,
    height: size,
    filterQuality: FilterQuality.medium,
    errorBuilder: (_, _, _) => Icon(Icons.watch, size: size),
  );
}
