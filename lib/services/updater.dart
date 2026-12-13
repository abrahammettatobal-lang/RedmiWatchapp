// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Updates the app from the GitHub releases of its own repository.
//
// Android: downloads the APK and installs it with a PackageInstaller session;
// from Android 12 on, after the first update, Android asks nothing.
// Windows: downloads the installer and runs it silently;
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
  const ReleaseInfo({
    required this.tag,
    required this.build,
    required this.page,
    this.apk,
    this.windowsSetup,
    this.msix,
    this.watchApp,
  });
  final String tag;
  final int build;
  final Uri page;
  final ReleaseAsset? apk;
  final ReleaseAsset? windowsSetup;

  /// The Windows package for installs made from the .msix.
  final ReleaseAsset? msix;

  /// The mailbox quick app for the watch (.rpk).
  final ReleaseAsset? watchApp;

  String get version => build > 0 ? '1.0.$build' : tag;

  /// The file that updates this copy. On Windows, a copy installed from the
  /// .msix ([packaged]) updates from the .msix, the rest from the installer.
  ReleaseAsset? assetFor(TargetPlatform platform, {bool packaged = false}) => switch (platform) {
    TargetPlatform.android => apk,
    TargetPlatform.windows => packaged ? msix : windowsSetup,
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
    ReleaseAsset? msix;
    ReleaseAsset? rpk;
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
      if (lower.endsWith('.msix')) msix ??= asset;
      if (lower.endsWith('.rpk')) rpk ??= asset;
    }
    final page = j['html_url']?.toString() ?? 'https://github.com/$repo/releases';
    return ReleaseInfo(
      tag: tag,
      build: buildFromTag(tag),
      page: Uri.parse(page),
      apk: apk,
      windowsSetup: setup,
      msix: msix,
      watchApp: rpk,
    );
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

  /// Installs [apk]. The first time Android may ask to confirm, and to allow
  /// installs from this app; after that it updates without a tap.
  static Future<void> installApk(File apk) => _channel.invokeMethod<void>('installApk', apk.path);

  /// Why Android refused the last update, if it did.
  static Future<String?> lastError() async {
    try {
      return await _channel.invokeMethod<String>('lastUpdateError');
    } on Object {
      return null;
    }
  }

  // ---------------------------------------------------------------- Windows

  /// True when this copy was installed from the .msix package: Windows keeps
  /// those under ...\WindowsApps\.
  static bool get runsAsMsix => isMsixPath(Platform.resolvedExecutable);

  static bool isMsixPath(String exe) => exe.toLowerCase().contains(r'\windowsapps\');

  /// Installs the downloaded file without questions and opens the new
  /// version. The caller then exits: a hidden PowerShell waits for this app
  /// to close, runs the installer, writes how it went next to the download
  /// and opens the app again, even when the install failed.
  static Future<void> runWindowsUpdate(File file, {required int build}) async {
    final dir = file.parent.path;
    final args = file.path.toLowerCase().endsWith('.msix')
        ? msixUpdateArgs(file.path, pid: pid, resultPath: resultFile(dir), build: build)
        : setupUpdateArgs(
            setup: file.path,
            logPath: '$dir\\update-setup.log',
            resultPath: resultFile(dir),
            build: build,
            pid: pid,
            exe: Platform.resolvedExecutable,
          );
    await Process.start('powershell.exe', args, mode: ProcessStartMode.detached);
  }

  /// Where the helper writes the build and the exit code after an install.
  static String resultFile(String dir) => '$dir\\update-result.txt';

  /// The last Windows install that failed, if any: (build, exit code).
  static Future<(int, String)?> lastFailedWindowsUpdate() async {
    try {
      final f = File(resultFile((await downloadDir()).path));
      if (!await f.exists()) return null;
      final parts = (await f.readAsString()).trim().split(RegExp(r'\s+'));
      final build = int.tryParse(parts.first);
      final code = parts.length > 1 ? parts.sublist(1).join(' ') : '';
      if (build == null || code == '0') {
        await _delete(f);
        return null;
      }
      return (build, code);
    } catch (_) {
      return null;
    }
  }

  /// Forgets a failed install, so the next check tries again.
  static Future<void> clearFailedWindowsUpdate() async {
    try {
      await _delete(File(resultFile((await downloadDir()).path)));
    } catch (_) {}
  }

  static String _ps(String s) => "'${s.replaceAll("'", "''")}'";

  static const _hidden = ['-NoProfile', '-NonInteractive', '-WindowStyle', 'Hidden', '-ExecutionPolicy', 'Bypass'];

  /// PowerShell for an update with the setup .exe: waits for [pid] to end,
  /// runs the setup silently with a log, records its exit code and opens
  /// the installed app (or this copy, when the install is not found).
  static List<String> setupUpdateArgs({
    required String setup,
    required String logPath,
    required String resultPath,
    required int build,
    required int pid,
    required String exe,
  }) {
    final setupArgs = [...windowsSetupArgs, '/NOLAUNCH', '/LOG="$logPath"'].join(' ');
    final script = [
      'Wait-Process -Id $pid -Timeout 30 -ErrorAction SilentlyContinue',
      'try { \$p = Start-Process -FilePath ${_ps(setup)} -ArgumentList ${_ps(setupArgs)} -Wait -PassThru; '
          '\$code = \$p.ExitCode } catch { \$code = \$_.Exception.Message }',
      'Set-Content -LiteralPath ${_ps(resultPath)} -Value ("$build " + \$code)',
      '\$k = Get-ItemProperty ${_ps('HKCU:\\Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\$innoAppId')} '
          '-ErrorAction SilentlyContinue',
      '\$exe = ${_ps(exe)}',
      "if (\$k -and \$k.InstallLocation) { \$n = Join-Path \$k.InstallLocation 'zinarix_watch.exe'; "
          'if (Test-Path -LiteralPath \$n) { \$exe = \$n } }',
      'Start-Process -FilePath \$exe',
    ].join('; ');
    return [..._hidden, '-Command', script];
  }

  /// Inno Setup's key for the installed copy (AppId in installer/zinarix-watch.iss).
  static const innoAppId = '{E3AC0845-EF82-4FE8-8CB6-90170CDA88ED}_is1';

  /// PowerShell that waits for this app to close, installs the .msix over it
  /// and opens it again from its Start menu entry.
  static List<String> msixUpdateArgs(String path, {int? pid, String? resultPath, int build = 0}) {
    final script = [
      pid == null ? 'Start-Sleep -Seconds 2' : 'Wait-Process -Id $pid -Timeout 30 -ErrorAction SilentlyContinue',
      'try { Add-AppxPackage -Path ${_ps(path)} -ForceApplicationShutdown -ForceUpdateFromAnyVersion '
          '-ErrorAction Stop; \$code = 0 } catch { \$code = \$_.Exception.Message }',
      if (resultPath != null) 'Set-Content -LiteralPath ${_ps(resultPath)} -Value ("$build " + \$code)',
      '\$p = Get-AppxPackage -Name $msixName',
      "if (\$p) { Start-Process ('shell:AppsFolder\\' + \$p.PackageFamilyName + '!$msixAppId') }",
    ].join('; ');
    return [..._hidden, '-Command', script];
  }

  /// Identity in windows/msix/AppxManifest.xml.
  static const msixName = 'Zinarix.ZinarixWatch';
  static const msixAppId = 'ZinarixWatch';

  /// Arguments for an update: no windows, no questions, close
  /// the running app if it is still open, and no restart of Windows.
  static const windowsSetupArgs = ['/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/CLOSEAPPLICATIONS'];
}

class _DigestSink implements Sink<Digest> {
  late Digest value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}
