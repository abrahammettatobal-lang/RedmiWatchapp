// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiDataUploadService.java, XiaomiRpkService.java,
// XiaomiWatchfaceService.java, XiaomiFWHelper.java), AGPL-3.0-or-later.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' as hash;

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_mass.pb.dart';
import '../protocol/gen/xiaomi/wear_thirdparty_app.pb.dart';
import '../protocol/gen/xiaomi/wear_watch_face.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

/// What a file picked by the user turned out to be.
class InspectedFile {
  final InstallableKind kind;
  final String id;
  final String name;
  final String version;
  final int versionCode;
  final int? previewWidth;
  final int? previewHeight;
  final Uint8List bytes;
  const InspectedFile(
    this.kind,
    this.id,
    this.name,
    this.version,
    this.bytes, {
    this.versionCode = 1,
    this.previewWidth,
    this.previewHeight,
  });
}

class InvalidInstallFile implements Exception {
  final String message;
  const InvalidInstallFile(this.message);
  @override
  String toString() => message;
}

/// Recognises .rpk quick apps and .bin watchfaces (XiaomiFWHelper).
abstract final class FileInspector {
  static const maxSize = 128 * 1024 * 1024;
  static const _v3Header = [0x00, 0x00, 0x06, 0x07, 0x00, 0x02, 0x00, 0x01];

  static InspectedFile inspect(Uint8List b, {String? fileName}) {
    if (b.isEmpty) throw const InvalidInstallFile('El archivo está vacío.');
    if (b.length > maxSize) throw const InvalidInstallFile('El archivo es demasiado grande.');
    return _watchface(b) ?? _watchfaceV3(b, fileName) ?? _rpk(b) ?? (throw _unknown(b));
  }

  static InvalidInstallFile _unknown(Uint8List b) {
    if (b.length > 4 && b[0] == 96 && b[1] == 90 && b[2] == 90 && b[4] == 126) {
      return const InvalidInstallFile(
        'Parece un firmware. Instalar firmware desde la app está desactivado porque no se ha probado en el Redmi Watch 6.',
      );
    }
    return const InvalidInstallFile('No reconozco el archivo. Usa una carátula .bin o una app rápida .rpk.');
  }

  static String? _cString(Uint8List b, int offset, [int max = 64]) {
    if (offset >= b.length) return null;
    var end = offset;
    while (end < b.length && end < offset + max && b[end] != 0) {
      end++;
    }
    if (end == offset) return null;
    return utf8.decode(b.sublist(offset, end), allowMalformed: true);
  }

  static int _u16(Uint8List b, int o) => b[o] | (b[o + 1] << 8);
  static int _u32(Uint8List b, int o) => b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24);

  static InspectedFile? _watchface(Uint8List b) {
    if (b.length < 0x80 || b[0] != 0x5a || b[1] != 0xa5) return null;
    final id = _cString(b, 0x28);
    if (id == null || !RegExp(r'^\d+$').hasMatch(id)) return null;
    String name;
    if (b[0x68] == 0xff && b[0x69] == 0xff && b[0x6a] == 0xff && b[0x6b] == 0xff) {
      name = _localizedName(b, _u32(b, 0x74), _u32(b, 0x78)) ?? 'Carátula $id';
    } else {
      name = _cString(b, 0x68) ?? 'Carátula $id';
    }
    return InspectedFile(InstallableKind.watchface, id, name, '', b);
  }

  // Locale order of the watchface i18n bitmap.
  static const _faceLocales = [
    'en_US',
    'zh_CN',
    'zh_TW',
    'ja_JP',
    'es_ES',
    'fr_FR',
    'de_DE',
    'ru_RU',
    'pt_BR',
    'pt_PT',
    'it_IT',
    'ko_KR', //
    'tr_TR',
    'nl_NL',
    'th_TH',
    'sv_SE',
    'da_DK',
    'vi_VN',
    'nb_NO',
    'pl_PL',
    'fi_FI',
    'in_ID',
    'el_GR',
    'ro_RO',
    'cs_CZ', 'uk_UA', 'hu_HU', 'sk_SK', 'ar_EG', 'iw_IL', 'zh_HK',
  ];

  /// Picks Spanish, then English, then the first available name.
  static String? _localizedName(Uint8List b, int offset, int size) {
    if (size <= 8 || offset < 0 || offset + size > b.length) return null;
    final bd = ByteData.sublistView(b, offset, offset + size);
    final mask = bd.getUint64(0, Endian.little);
    final present = [
      for (var i = 0; i < 64; i++)
        if (mask & (1 << i) != 0) i,
    ];
    if (size < 8 + present.length * 4) return null;
    final sizes = [for (var k = 0; k < present.length; k++) bd.getUint32(8 + k * 4, Endian.little)];
    int pick() {
      for (final want in ['es', 'en']) {
        for (var k = 0; k < present.length; k++) {
          final i = present[k];
          if (i < _faceLocales.length && _faceLocales[i].startsWith(want)) return k;
        }
      }
      return 0;
    }

    final k = pick();
    var start = 8 + present.length * 4;
    for (var j = 0; j < k; j++) {
      start += sizes[j];
    }
    if (start + sizes[k] > size) return null;
    return utf8.decode(b.sublist(offset + start, offset + start + sizes[k]), allowMalformed: true);
  }

  static InspectedFile? _watchfaceV3(Uint8List b, String? fileName) {
    if (b.length < 100) return null;
    for (var i = 0; i < _v3Header.length; i++) {
      if (b[i] != _v3Header[i]) return null;
    }
    final nameLen = b[20];
    final name = utf8.decode(b.sublist(21, 21 + nameLen), allowMalformed: true);
    // Gadgetbridge does not know where V3 files keep their id. The digits of
    // the file name (as published by watchface sites) are the best guess.
    final digits = RegExp(r'\d{5,}').firstMatch(fileName ?? '')?.group(0);
    if (digits == null) {
      throw const InvalidInstallFile(
        'Esta carátula usa el formato nuevo (v3) y no trae su número dentro. Renombra el archivo con el número de la carátula, por ejemplo 36700123.bin, y vuelve a intentarlo.',
      );
    }
    int? w, h;
    final po = _u32(b, 89);
    if (po > 0 && po + 9 <= b.length && b[po] == 1) {
      w = _u16(b, po + 5);
      h = _u16(b, po + 7);
    }
    return InspectedFile(InstallableKind.watchface, digits, name, 'v3', b, previewWidth: w, previewHeight: h);
  }

  static InspectedFile? _rpk(Uint8List b) {
    if (b.length < 4 || b[0] != 0x50 || b[1] != 0x4b) return null; // "PK"
    try {
      final zip = ZipDecoder().decodeBytes(b);
      final manifest = zip.findFile('manifest.json');
      if (manifest == null) throw const InvalidInstallFile('El .rpk no tiene manifest.json.');
      final json = jsonDecode(utf8.decode(manifest.content)) as Map<String, dynamic>;
      final id = json['package'] as String?;
      final name = json['name'] as String?;
      final version = '${json['versionName'] ?? ''}';
      if (id == null || name == null) {
        throw const InvalidInstallFile('Al manifest.json del .rpk le falta package o name.');
      }
      final code = json['versionCode'];
      return InspectedFile(
        InstallableKind.quickApp,
        id,
        name,
        version,
        b,
        versionCode: code is int ? code : int.tryParse('$code') ?? 1,
      );
    } on InvalidInstallFile {
      rethrow;
    } catch (_) {
      return null;
    }
  }
}

/// Bulk upload of a file on the data channel (XiaomiDataUploadService).
class DataUploadService extends WatchService {
  DataUploadService(super.link, super.events);

  static const cmdUploadStart = 0;
  static const typeWatchface = 16;
  static const typeFirmware = 32;
  static const typeRpk = 64;

  @override
  int get commandType => CommandType.dataUpload;

  StreamController<InstallProgress>? _progress;
  Uint8List? _bytes;
  int _type = 0;
  bool get busy => _bytes != null;

  /// Splits the upload payload into chunks: u16 total, u16 index (1-based), data.
  static List<Uint8List> buildChunks(int type, Uint8List bytes, int chunkSize, {int resumePosition = 0}) {
    final md5 = hash.md5.convert(bytes).bytes;
    final body = BytesBuilder()
      ..addByte(0)
      ..addByte(type)
      ..add(md5)
      ..add((ByteData(4)..setUint32(0, bytes.length, Endian.little)).buffer.asUint8List())
      ..add(Uint8List.sublistView(bytes, resumePosition));
    final b1 = body.takeBytes();
    final crc = getCrc32(b1);
    final payload = Uint8List(b1.length + 4)
      ..setRange(0, b1.length, b1)
      ..buffer.asByteData().setUint32(b1.length, crc, Endian.little);
    final part = chunkSize - 4;
    final total = (payload.length + part - 1) ~/ part;
    return [
      for (var i = 0; i < total; i++)
        Uint8List(4 + (i == total - 1 ? payload.length - i * part : part))
          ..buffer.asByteData().setUint16(0, total, Endian.little)
          ..buffer.asByteData().setUint16(2, i + 1, Endian.little)
          ..setRange(4, 4 + (i == total - 1 ? payload.length - i * part : part), payload, i * part),
    ];
  }

  /// Asks the watch to accept [bytes]; progress ends with stage 'done'.
  Stream<InstallProgress> upload(int type, Uint8List bytes) {
    if (busy) return Stream.error(StateError('Ya hay una transferencia en curso.'));
    _bytes = bytes;
    _type = type;
    final c = StreamController<InstallProgress>();
    _progress = c;
    c.add(InstallProgress(0, bytes.length, 'Pidiendo permiso al reloj'));
    send(
      cmdUploadStart,
      (cmd) => cmd.dataUpload = DataUpload(
        dataUploadRequest: DataUploadRequest(type: type, md5sum: hash.md5.convert(bytes).bytes, size: bytes.length),
      ),
    );
    return c.stream;
  }

  void _finish({Object? error}) {
    final c = _progress;
    final total = _bytes?.length ?? 0;
    _bytes = null;
    _progress = null;
    if (c == null) return;
    if (error != null) {
      c.addError(error);
    } else {
      c.add(InstallProgress(total, total, 'done'));
    }
    c.close();
  }

  void cancel() => _finish(error: StateError('Transferencia cancelada.'));

  @override
  void handle(Command cmd) {
    if (cmd.subtype != cmdUploadStart) return;
    final bytes = _bytes;
    if (bytes == null) return;
    final ack = cmd.dataUpload.dataUploadAck;
    if (ack.errno != 0) {
      _finish(error: StateError('El reloj rechazó el archivo (código ${ack.errno}).'));
      return;
    }
    final chunkSize = ack.hasChunkSize() && ack.chunkSize > 4 ? ack.chunkSize : 2048;
    final chunks = buildChunks(_type, bytes, chunkSize, resumePosition: ack.resumePosition);
    () async {
      for (var i = 0; i < chunks.length; i++) {
        if (_progress == null) return; // cancelled
        link.sendData(chunks[i]);
        await link.flush();
        _progress?.add(InstallProgress(bytes.length * (i + 1) ~/ chunks.length, bytes.length, 'Enviando'));
      }
      _finish();
    }().catchError((Object e) => _finish(error: e));
  }
}

class RpkService extends WatchService {
  RpkService(super.link, super.events, this.upload);
  final DataUploadService upload;

  static const cmdList = 0;
  static const cmdInstall = 1;
  static const cmdInstalled = 2;
  static const cmdDelete = 3;
  static const cmdLaunch = 4;
  static const cmdAppStatus = 7;
  /// A message for a watch app (phone to watch).
  static const cmdMessage = 8;

  /// What a watch app sends with interconnect (watch to phone).
  static const cmdWatchMessage = 9;

  /// Watch apps whose other half is this app. The watch only lets them send
  /// once it was told the phone side is connected.
  static const companions = {'dev.zinarix.watchbox'};

  /// An app heard from this recently is taken to be open: no need to launch it.
  static const openFor = Duration(minutes: 3);

  /// How long a launch gets to answer before the message is sent anyway.
  static const launchWait = Duration(seconds: 3);

  final _heard = <String, DateTime>{};
  final _launchTimers = <String, Timer>{};

  @override
  void initialize() => send(cmdList);

  void dispose() {
    for (final t in _launchTimers.values) {
      t.cancel();
    }
    _launchTimers.clear();
    _pendingMessages.clear();
    _heard.clear();
  }

  @override
  int get commandType => CommandType.rpk;

  final _sha = <String, List<int>>{};
  List<InstalledApp> apps = const [];
  final _listWaiters = <Completer<List<InstalledApp>>>[];
  InspectedFile? _pending;
  StreamController<InstallProgress>? _progress;
  final _pendingMessages = <String, List<Uint8List>>{};

  Future<List<InstalledApp>> list() {
    final c = Completer<List<InstalledApp>>();
    _listWaiters.add(c);
    send(cmdList);
    return c.future.timeout(const Duration(seconds: 10));
  }

  Stream<InstallProgress> install(InspectedFile f) {
    final c = StreamController<InstallProgress>();
    _pending = f;
    _progress = c;
    c.add(InstallProgress(0, f.bytes.length, 'Preparando ${f.name}'));
    send(
      cmdInstall,
      (cmd) => cmd.rpk = Rpk(
        rpkInfo: RpkInfo(id: f.id, unknown2: f.versionCode, size: f.bytes.length),
      ),
    );
    return c.stream;
  }

  void delete(String packageName) {
    final sha = _sha[packageName];
    send(
      cmdDelete,
      (c) => c.rpk = Rpk(
        rpkDel: RpkInfoList(id: packageName, sha: sha),
      ),
    );
  }

  /// Sends bytes to a quick app on the watch. It is launched first, unless it
  /// was heard from just now (launching could move it off its screen) and
  /// [open] does not ask for it.
  void sendMessage(String packageName, Uint8List payload, {bool open = false}) {
    final sha = _sha[packageName];
    final heard = _heard[packageName];
    if (!open && sha != null && heard != null && DateTime.now().difference(heard) < openFor) {
      _deliver(RpkInfoList(id: packageName, sha: sha), [payload]);
      return;
    }
    _pendingMessages.putIfAbsent(packageName, () => []).add(payload);
    if (sha == null) {
      send(cmdList);
    } else {
      _launch(packageName, sha);
    }
  }

  void _launch(String id, List<int> sha) {
    send(
      cmdLaunch,
      (c) => c.rpk = Rpk(
        rpkLaunch: RpkLaunch(
          app: RpkInfoList(id: id, sha: sha),
          wearPackage: id,
        ),
      ),
    );
    _launchTimers.remove(id)?.cancel();
    _launchTimers[id] = Timer(launchWait, () => _flush(id));
  }

  /// Tells the watch that the phone side of [app] is connected.
  void _announce(RpkInfoList app) => send(
    cmdAppStatus,
    (c) => c.rpk = Rpk(rpkSessionEnd: RpkSessionEnd(app: app.deepCopy(), unknown2: 1)),
  );

  void _deliver(RpkInfoList app, List<Uint8List> payloads) {
    _announce(app);
    for (final p in payloads) {
      send(
        cmdMessage,
        (c) => c.rpk = Rpk(
          rpkMessage: RpkMessage(app: app.deepCopy(), payload: p),
        ),
      );
    }
  }

  void _flush(String id) {
    _launchTimers.remove(id)?.cancel();
    final sha = _sha[id];
    if (sha == null) return;
    final payloads = _pendingMessages.remove(id);
    if (payloads != null) _deliver(RpkInfoList(id: id, sha: sha), payloads);
  }

  /// The watch says one of its apps just opened.
  void _appOpened(RpkInfoList app) {
    _sha[app.id] = app.sha;
    _heard[app.id] = DateTime.now();
    link.log.info('Se abrió la app ${app.id} en el reloj');
    if (_pendingMessages.containsKey(app.id)) {
      _flush(app.id);
    } else {
      _announce(RpkInfoList(id: app.id, sha: app.sha));
    }
  }

  @override
  void handle(Command cmd) {
    switch (cmd.subtype) {
      case cmdList:
        _sha.clear();
        apps = [
          for (final i in cmd.rpk.rpkList.rpkInfo)
            InstalledApp(i.id, i.name.isEmpty ? i.id : i.name, '', InstallableKind.quickApp),
        ];
        for (final i in cmd.rpk.rpkList.rpkInfo) {
          _sha[i.id] = i.sha;
        }
        for (final w in _listWaiters) {
          if (!w.isCompleted) w.complete(apps);
        }
        _listWaiters.clear();
        for (final id in companions) {
          final sha = _sha[id];
          if (sha != null) _announce(RpkInfoList(id: id, sha: sha));
        }
        for (final id in _pendingMessages.keys.toList()) {
          final sha = _sha[id];
          if (sha != null) {
            _launch(id, sha);
          } else {
            _pendingMessages.remove(id);
          }
        }
      case cmdInstalled || cmdDelete:
        send(cmdList);
      case cmdInstall:
        final f = _pending;
        final out = _progress;
        if (f == null || out == null) return;
        final status = cmd.rpk.rpkInstallStart.cmd;
        if (status != 0) {
          out.addError(StateError('El reloj no aceptó la app (estado $status).'));
          out.close();
          _pending = null;
          return;
        }
        upload
            .upload(DataUploadService.typeRpk, f.bytes)
            .listen(
              out.add,
              onError: out.addError,
              onDone: () {
                out.close();
                _pending = null;
                send(cmdList);
              },
            );
      case cmdMessage || cmdWatchMessage when cmd.rpk.hasRpkMessage():
        final m = cmd.rpk.rpkMessage;
        link.log.info('La app ${m.app.id} del reloj mandó ${m.payload.length} bytes');
        if (m.app.sha.isNotEmpty) _sha[m.app.id] = m.app.sha;
        _heard[m.app.id] = DateTime.now();
        final sha = _sha[m.app.id];
        if (companions.contains(m.app.id) && sha != null) _announce(RpkInfoList(id: m.app.id, sha: sha));
        emit(WatchAppMessage(m.app.id, m.payload));
      default:
        // Subtype 6 (and whatever a firmware uses) carries the app that opened.
        if (cmd.rpk.hasRpkDel()) {
          _appOpened(cmd.rpk.rpkDel);
        } else {
          link.log.info('El reloj mandó un aviso de apps que no conozco (20/${cmd.subtype})');
        }
    }
  }
}

class WatchfaceService extends WatchService {
  WatchfaceService(super.link, super.events, this.upload);
  final DataUploadService upload;

  static const cmdList = 0;
  static const cmdSet = 1;
  static const cmdDelete = 2;
  static const cmdInstall = 4;

  @override
  int get commandType => CommandType.watchface;

  List<InstalledApp> faces = const [];
  String? activeId;
  final _listWaiters = <Completer<List<InstalledApp>>>[];
  InspectedFile? _pending;
  StreamController<InstallProgress>? _progress;

  Future<List<InstalledApp>> list() {
    final c = Completer<List<InstalledApp>>();
    _listWaiters.add(c);
    send(cmdList);
    return c.future.timeout(const Duration(seconds: 10));
  }

  void setActive(String id) {
    activeId = id;
    send(cmdSet, (c) => c.watchface = Watchface(watchfaceId: id));
  }

  /// Refuses to delete the active face or a built-in one, like Gadgetbridge.
  void delete(String id) {
    final face = faces.where((f) => f.packageName == id).firstOrNull;
    if (face == null) throw StateError('No conozco esa carátula.');
    if (!face.removable) throw StateError('Esa carátula viene con el reloj y no se puede borrar.');
    if (id == activeId) throw StateError('No se puede borrar la carátula que está en uso.');
    send(cmdDelete, (c) => c.watchface = Watchface(watchfaceId: id));
  }

  Stream<InstallProgress> install(InspectedFile f) {
    final c = StreamController<InstallProgress>();
    _pending = f;
    _progress = c;
    c.add(InstallProgress(0, f.bytes.length, 'Preparando ${f.name}'));
    send(
      cmdInstall,
      (cmd) => cmd.watchface = Watchface(
        watchfaceInstallStart: WatchfaceInstallStart(id: f.id, size: f.bytes.length),
      ),
    );
    return c.stream;
  }

  @override
  void handle(Command cmd) {
    switch (cmd.subtype) {
      case cmdList:
        activeId = null;
        faces = [
          for (final w in cmd.watchface.watchfaceList.watchface)
            InstalledApp(w.id, w.name, '', InstallableKind.watchface, removable: w.canDelete),
        ];
        for (final w in cmd.watchface.watchfaceList.watchface) {
          if (w.active) activeId = w.id;
        }
        for (final w in _listWaiters) {
          if (!w.isCompleted) w.complete(faces);
        }
        _listWaiters.clear();
      case cmdDelete:
        send(cmdList);
      case cmdInstall:
        final f = _pending;
        final out = _progress;
        if (f == null || out == null) return;
        final status = cmd.watchface.installStatus;
        if (status != 0) {
          out.addError(
            StateError(
              status == 2 ? 'Esa carátula ya está instalada.' : 'El reloj no aceptó la carátula (estado $status).',
            ),
          );
          out.close();
          _pending = null;
          return;
        }
        upload
            .upload(DataUploadService.typeWatchface, f.bytes)
            .listen(
              out.add,
              onError: out.addError,
              onDone: () {
                out.close();
                _pending = null;
                setActive(f.id);
                send(cmdList);
              },
            );
    }
  }
}
