// SPDX-License-Identifier: AGPL-3.0-or-later
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:metta_watch/services/updater.dart';

const repo = 'abrahammettatobal-lang/RedmiWatchapp';

Map<String, Object?> release(List<int> apk) => {
  'tag_name': 'build-7',
  'html_url': 'https://github.com/$repo/releases/tag/build-7',
  'assets': [
    {
      'name': 'zinarix-watch.apk',
      'size': apk.length,
      'digest': 'sha256:${sha256.convert(apk)}',
      'browser_download_url': 'https://github.com/$repo/releases/download/build-7/zinarix-watch.apk',
    },
    {
      'name': 'zinarix-watch-setup.exe',
      'size': 10,
      'browser_download_url': 'https://github.com/$repo/releases/download/build-7/zinarix-watch-setup.exe',
    },
    {
      'name': 'zinarix-watch.msix',
      'size': 12,
      'browser_download_url': 'https://github.com/$repo/releases/download/build-7/zinarix-watch.msix',
    },
    {
      'name': 'zinarix-watch.rpk',
      'size': 9,
      'browser_download_url': 'https://github.com/$repo/releases/download/build-7/zinarix-watch.rpk',
    },
    {'name': 'otro.apk', 'size': 1, 'browser_download_url': 'https://example.com/otro.apk'},
  ],
};

void main() {
  test('reads the build number from the tag', () {
    expect(Updater.buildFromTag('build-12'), 12);
    expect(Updater.buildFromTag('v1.0'), 0);
    expect(Updater.buildFromTag('build-x'), 0);
  });

  test('finds the APK and the Windows installer, and ignores files from elsewhere', () {
    final r = Updater.parseRelease(release([1, 2, 3]), repo);
    expect(r.build, 7);
    expect(r.version, '1.0.7');
    expect(r.assetFor(TargetPlatform.android)!.name, 'zinarix-watch.apk');
    expect(r.assetFor(TargetPlatform.android)!.sha256, sha256.convert([1, 2, 3]).toString());
    expect(r.assetFor(TargetPlatform.windows)!.name, 'zinarix-watch-setup.exe');
    expect(r.assetFor(TargetPlatform.linux), isNull);
  });

  test('a release from another repository brings no files', () {
    final r = Updater.parseRelease(release([1]), 'otra/cuenta');
    expect(r.apk, isNull);
    expect(r.windowsSetup, isNull);
  });

  test('only newer builds count as updates', () async {
    final apk = utf8.encode('apk');
    final client = MockClient((r) async => http.Response(jsonEncode(release(apk)), 200));
    final rel = (await Updater(client: client, currentBuild: 6).latest())!;
    expect(Updater(client: client, currentBuild: 6).isNewer(rel), isTrue);
    expect(Updater(client: client, currentBuild: 7).isNewer(rel), isFalse);
  });

  test('no releases yet gives null; rate limits give a clear message', () async {
    expect(await Updater(client: MockClient((_) async => http.Response('', 404))).latest(), isNull);
    expect(
      Updater(client: MockClient((_) async => http.Response('', 403))).latest(),
      throwsA(isA<UpdateException>().having((e) => e.message, 'message', contains('limitó'))),
    );
  });

  test('downloads the file and checks its digest', () async {
    final apk = List<int>.generate(5000, (i) => i % 251);
    final dir = await Directory.systemTemp.createTemp('upd');
    addTearDown(() => dir.delete(recursive: true));
    final rel = Updater.parseRelease(release(apk), repo);
    final good = Updater(client: MockClient((r) async => http.Response.bytes(apk, 200)));
    final progress = <double>[];
    final f = await good.download(rel.apk!, dir, onProgress: progress.add);
    expect(await f.readAsBytes(), apk);
    expect(progress.last, 1.0);

    final tampered = [...apk]..[10] = 0;
    final bad = Updater(client: MockClient((r) async => http.Response.bytes(tampered, 200)));
    await expectLater(
      bad.download(rel.apk!, dir),
      throwsA(isA<UpdateException>().having((e) => e.message, 'message', contains('no coincide'))),
    );
    expect(File('${dir.path}/zinarix-watch.apk').existsSync(), isFalse);

    final short = Updater(client: MockClient((r) async => http.Response.bytes(apk.sublist(0, 10), 200)));
    await expectLater(short.download(rel.apk!, dir), throwsA(isA<UpdateException>()));
  });

  test('the Windows update runs the installer silently and lets it close the app', () {
    expect(Updater.windowsSetupArgs, containsAll(['/VERYSILENT', '/SUPPRESSMSGBOXES', '/CLOSEAPPLICATIONS']));
    final script = Updater.setupUpdateArgs(
      setup: r'C:\Users\Abraham Metta\Temp\updates\zinarix-watch-setup.exe',
      logPath: r'C:\Users\Abraham Metta\Temp\updates\update-setup.log',
      resultPath: r'C:\Users\Abraham Metta\Temp\updates\update-result.txt',
      build: 22,
      pid: 4242,
      exe: r"C:\Apps\it's\zinarix_watch.exe",
    ).last;
    // Waits for this app to close first, so the setup can replace its files.
    expect(script.indexOf('Wait-Process -Id 4242'), lessThan(script.indexOf('Start-Process -FilePath')));
    expect(script, contains(r"-FilePath 'C:\Users\Abraham Metta\Temp\updates\zinarix-watch-setup.exe'"));
    expect(script, contains(r'/NOLAUNCH /LOG="C:\Users\Abraham Metta\Temp\updates\update-setup.log"'));
    expect(script, contains(r'-Wait -PassThru'));
    expect(script, contains(r'("22 " + $code)'));
    expect(script, contains(Updater.innoAppId));
    expect(script, contains(r"$exe = 'C:\Apps\it''s\zinarix_watch.exe'"));
    expect(script, endsWith(r'Start-Process -FilePath $exe'));
  });

  test('copies installed from the MSIX update from the MSIX', () {
    final r = Updater.parseRelease(release([1]), repo);
    expect(r.assetFor(TargetPlatform.windows, packaged: true)!.name, 'zinarix-watch.msix');
    expect(r.watchApp!.name, 'zinarix-watch.rpk');
    expect(
      Updater.isMsixPath(r'C:\Program Files\WindowsApps\Zinarix.ZinarixWatch_1.0.18.0_x64__abc\zinarix_watch.exe'),
      isTrue,
    );
    expect(Updater.isMsixPath(r'C:\Users\a\AppData\Local\Programs\Zinarix Watch\zinarix_watch.exe'), isFalse);
    final script = Updater.msixUpdateArgs(r"C:\Temp\it's\zinarix-watch.msix").last;
    expect(script, contains(r"Add-AppxPackage -Path 'C:\Temp\it''s\zinarix-watch.msix'"));
    expect(script, contains(r"'shell:AppsFolder\' + $p.PackageFamilyName + '!ZinarixWatch'"));
  });
}
