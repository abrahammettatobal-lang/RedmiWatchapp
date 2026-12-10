// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:typed_data';

import 'package:universal_ble/universal_ble.dart';

import '../../domain/models.dart';
import 'transport.dart';

/// GATT layout of the watch. The values are filled from Gadgetbridge's
/// Xiaomi BLE support once its source is available; until then they are
/// empty and [BleTransport.connect] refuses to run.
class XiaomiGatt {
  final String service;
  final String write;
  final String notify;
  const XiaomiGatt({required this.service, required this.write, required this.notify});

  bool get isConfigured => service.isNotEmpty && write.isNotEmpty && notify.isNotEmpty;

  static const pending = XiaomiGatt(service: '', write: '', notify: '');
}

class BleTransport implements WatchTransport {
  BleTransport({this.gatt = XiaomiGatt.pending});

  final XiaomiGatt gatt;
  final _incoming = StreamController<Uint8List>.broadcast();
  final _link = StreamController<bool>.broadcast();
  final _subs = <StreamSubscription<dynamic>>[];
  String? _deviceId;
  int _mtu = 23;

  @override
  TransportKind get kind => TransportKind.ble;
  @override
  Stream<Uint8List> get incoming => _incoming.stream;
  @override
  Stream<bool> get linkUp => _link.stream;
  @override
  int get maxWriteSize => _mtu - 3;

  /// Scans for watches. Stops after [timeout].
  static Stream<FoundWatch> scan({Duration timeout = const Duration(seconds: 12)}) {
    final out = StreamController<FoundWatch>();
    final seen = <String>{};
    late StreamSubscription<BleDevice> sub;
    Timer? stopTimer;
    Future<void> stop() async {
      stopTimer?.cancel();
      await sub.cancel();
      await UniversalBle.stopScan();
      await out.close();
    }

    out.onListen = () async {
      if (!await UniversalBle.hasPermissions()) {
        await UniversalBle.requestPermissions();
      }
      sub = UniversalBle.scanStream.listen((d) {
        final name = d.name ?? '';
        if (name.isEmpty || !seen.add(d.deviceId)) return;
        out.add(FoundWatch(d.deviceId, name, TransportKind.ble, rssi: d.rssi));
      });
      await UniversalBle.startScan();
      stopTimer = Timer(timeout, stop);
    };
    out.onCancel = stop;
    return out.stream;
  }

  @override
  Future<void> connect(String deviceId) async {
    if (!gatt.isConfigured) {
      throw const TransportException('Faltan los UUID de Bluetooth LE del reloj');
    }
    _deviceId = deviceId;
    _subs.add(UniversalBle.connectionStream(deviceId).listen(_link.add));
    await UniversalBle.connect(deviceId, timeout: const Duration(seconds: 20));
    await UniversalBle.discoverServices(deviceId);
    try {
      _mtu = await UniversalBle.requestMtu(deviceId, 247);
    } catch (_) {
      // Windows negotiates the MTU on its own; keep the safe default.
    }
    _subs.add(
      UniversalBle.characteristicValueStream(deviceId, gatt.notify, serviceId: gatt.service).listen(_incoming.add),
    );
    await UniversalBle.subscribeNotifications(deviceId, gatt.service, gatt.notify);
  }

  @override
  Future<void> disconnect() async {
    for (final s in _subs) {
      await s.cancel();
    }
    _subs.clear();
    final id = _deviceId;
    if (id != null) await UniversalBle.disconnect(id);
    _link.add(false);
  }

  @override
  Future<void> write(Uint8List data) async {
    final id = _deviceId;
    if (id == null) throw const TransportException('Sin conexión');
    for (var off = 0; off < data.length; off += maxWriteSize) {
      final end = (off + maxWriteSize).clamp(0, data.length);
      await UniversalBle.write(
        id,
        gatt.service,
        gatt.write,
        Uint8List.sublistView(data, off, end),
        withoutResponse: true,
      );
    }
  }
}
