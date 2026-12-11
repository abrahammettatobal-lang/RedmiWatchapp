// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Updates the app from the GitHub releases of its own repository.
//
// Android: downloads the APK and opens the system installer, which asks the
// user to confirm. Windows: downloads the installer and runs it silently;
// it closes the app, replaces it and opens it again. Files are only taken from this repository's releases, and their
// size (and SHA-256, when GitHub gives one) has to match.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../app/brand.dart';

/// One file attached to a release.
class ReleaseAsset {
  const ReleaseAsset({required this.name, required this.url, required this.size, this.sha256});
  final String name;
  final Uri url;
  final int size;

  /// Lowercase hex, when GitHub published the digest.
  final String? sha256;
}

/// The newest release and the file for this platform.
class ReleaseInfo {
  const ReleaseInfo({required this.tag, required this.build, required this.page, this.apk, this.windowsSetup});
  final String tag;
  final int build;
  final Uri page;
  final ReleaseAsset? apk;
  final ReleaseAsset? windowsSetup;

  String get version => build > 0 ? '1.0.$build' : tag;

  ReleaseAsset? assetFor(TargetPlatform platform) => switch (platform) {
    TargetPlatform.android => apk,
    TargetPlatform.windows => windowsSetup,
    _ => null,
  };
}

class UpdateException implements Exception {
  const UpdateException(this.message);
  final String message;
  @override
  String toString() => message;
}

class Updater {
  Updater({http.Client? client, this.repo = githubRepo, this.currentBuild = appBuild})
    : _client = client ?? http.Client();

  final http.Client _client;
  final String repo;
  final int currentBuild;

  static const _channel = MethodChannel('metta_watch/system');

  /// "build-12" gives 12. Other tags give 0.
  static int buildFromTag(String tag) => int.tryParse(RegExp(r'^build-(\d+)$').firstMatch(tag)?.group(1) ?? '') ?? 0;

  /// Reads the newest release. Null when the repository has none.
  Future<ReleaseInfo?> latest() async {
    final http.Response r;
    try {
      r = await _client
          .get(
            Uri.parse('https://api.github.com/repos/$repo/releases/latest'),
            headers: {
              'Accept': 'application/vnd.github+json',
              'User-Agent': 'zinarix-watch-updater',
              'X-GitHub-Api-Version': '2022-11-28',
            },
          )
          .timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw const UpdateException('GitHub no respondió. Revisa tu conexión.');
    } on SocketException {
      throw const UpdateException('No hay conexión a internet.');
    }
    if (r.statusCode == 404) return null;
    if (r.statusCode == 403 || r.statusCode == 429) {
      throw const UpdateException('GitHub limitó las consultas por un rato. Intenta más tarde.');
    }
    if (r.statusCode != 200) throw UpdateException('GitHub respondió con el error ${r.statusCode}.');
    return parseRelease(jsonDecode(r.body) as Map<String, Object?>, repo);
  }

  /// Turns the API's answer into a [ReleaseInfo]. Assets whose download
  /// address isn't in [repo]'s releases are ignored.
  static ReleaseInfo parseRelease(Map<String, Object?> j, String repo) {
    final tag = j['tag_name']?.toString() ?? '';
    final prefix = 'https://github.com/$repo/releases/download/';
    ReleaseAsset? apk;
    ReleaseAsset? setup;
    for (final a in (j['assets'] as List? ?? const [])) {
      if (a is! Map) continue;
      final name = a['name']?.toString() ?? '';
      final url = a['browser_download_url']?.toString() ?? '';
      if (!url.startsWith(prefix)) continue;
      final digest = a['digest']?.toString() ?? '';
      final asset = ReleaseAsset(
        name: name,
        url: Uri.parse(url),
        size: (a['size'] as num?)?.toInt() ?? 0,
        sha256: digest.startsWith('sha256:') ? digest.substring(7).toLowerCase() : null,
      );
      final lower = name.toLowerCase();
      if (lower.endsWith('.apk')) apk ??= asset;
      if (lower.endsWith('-setup.exe')) setup ??= asset;
    }
    final page = j['html_url']?.toString() ?? 'https://github.com/$repo/releases';
    return ReleaseInfo(tag: tag, build: buildFromTag(tag), page: Uri.parse(page), apk: apk, windowsSetup: setup);
  }

  /// True when [r] is a newer build than this copy. A local build (0) only
  /// updates to numbered builds.
  bool isNewer(ReleaseInfo r) => r.build > currentBuild;

  /// Downloads [asset] into [dir], checking its size and digest.
  Future<File> download(ReleaseAsset asset, Directory dir, {void Function(double progress)? onProgress}) async {
    await dir.create(recursive: true);
    final file = File('${dir.path}${Platform.pathSeparator}${asset.name}');
    final req = http.Request('GET', asset.url)..headers['User-Agent'] = 'zinarix-watch-updater';
    final http.StreamedResponse res;
    try {
      res = await _client.send(req).timeout(const Duration(seconds: 30));
    } on TimeoutException {
      throw const UpdateException('La descarga no empezó. Revisa tu conexión.');
    } on SocketException {
      throw const UpdateException('No hay conexión a internet.');
    }
    if (res.statusCode != 200) throw UpdateException('La descarga falló (error ${res.statusCode}).');
    final total = asset.size > 0 ? asset.size : (res.contentLength ?? 0);
    final sink = file.openWrite();
    final hashOut = _DigestSink();
    final hasher = sha256.startChunkedConversion(hashOut);
    var got = 0;
    try {
      await for (final chunk in res.stream.timeout(const Duration(seconds: 60))) {
        sink.add(chunk);
        hasher.add(chunk);
        got += chunk.length;
        if (total > 0) onProgress?.call((got / total).clamp(0, 1).toDouble());
      }
    } on TimeoutException {
      await sink.close();
      await _delete(file);
      throw const UpdateException('La descarga se detuvo. Intenta otra vez.');
    }
    await sink.close();
    hasher.close();
    if (asset.size > 0 && got != asset.size) {
      await _delete(file);
      throw const UpdateException('El archivo llegó incompleto. Intenta otra vez.');
    }
    final want = asset.sha256;
    if (want != null && hashOut.value.toString() != want) {
      await _delete(file);
      throw const UpdateException('El archivo descargado no coincide con el publicado. No lo instalé.');
    }
    return file;
  }

  static Future<void> _delete(File f) async {
    try {
      await f.delete();
    } catch (_) {}
  }

  /// Where downloads go before they are installed.
  static Future<Directory> downloadDir() async =>
      Directory('${(await getTemporaryDirectory()).path}${Platform.pathSeparator}updates');

  // ---------------------------------------------------------------- Android

  /// False when Android still needs the user to allow installs from this app.
  static Future<bool> canInstallApks() async => await _channel.invokeMethod<bool>('canInstallApks') ?? true;

  /// Opens the screen where the user allows this app to install updates.
  static Future<void> openInstallSettings() => _channel.invokeMethod<void>('openInstallSettings');

  /// Opens the system installer for [apk]. Android asks the user to confirm.
  static Future<void> installApk(File apk) => _channel.invokeMethod<void>('installApk', apk.path);

  // ---------------------------------------------------------------- Windows

  /// Runs the downloaded [setup] without questions. It waits for this app to
  /// close, installs the new version and opens it. The caller then exits.
  static Future<void> runWindowsSetup(File setup) async {
    await Process.start(setup.path, windowsSetupArgs, mode: ProcessStartMode.detached);
  }

  /// Arguments for an update: a small progress window, no questions, close
  /// the running app if it is still open, and no restart of Windows.
  static const windowsSetupArgs = ['/SILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/CLOSEAPPLICATIONS'];
}

class _DigestSink implements Sink<Digest> {
  late Digest value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}
