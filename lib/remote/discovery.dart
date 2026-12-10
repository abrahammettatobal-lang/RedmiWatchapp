// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Lets a PC find the phone on the local network: the PC broadcasts a small
// UDP question and phones running Metta Watch answer with their name and
// port. Nothing secret travels here; the secure handshake comes after.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

const defaultHubPort = 47820;
const defaultDiscoveryPort = 47821;
const _question = 'METTA-WATCH?';

class DiscoveryAnswer {
  const DiscoveryAnswer({required this.id, required this.name, required this.port, this.host = ''});
  final String id;
  final String name;
  final int port;
  final String host;

  Map<String, Object?> toJson() => {'metta': 1, 'id': id, 'name': name, 'port': port};

  static DiscoveryAnswer? parse(String text, String host) {
    try {
      final j = jsonDecode(text);
      if (j is! Map || j['metta'] != 1) return null;
      return DiscoveryAnswer(id: '${j['id']}', name: '${j['name']}', port: (j['port'] as num).toInt(), host: host);
    } catch (_) {
      return null;
    }
  }
}

/// Phone side: answers questions from PCs.
class DiscoveryResponder {
  DiscoveryResponder._(this._socket);
  final RawDatagramSocket _socket;

  static Future<DiscoveryResponder> start(int port, DiscoveryAnswer Function() answer) async {
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: true);
    socket.listen((event) {
      if (event != RawSocketEvent.read) return;
      final d = socket.receive();
      if (d == null || utf8.decode(d.data, allowMalformed: true).trim() != _question) return;
      socket.send(utf8.encode(jsonEncode(answer().toJson())), d.address, d.port);
    });
    return DiscoveryResponder._(socket);
  }

  void close() => _socket.close();
}

/// PC side: asks the network and collects the phones that answer.
Future<List<DiscoveryAnswer>> discoverHubs({
  int port = defaultDiscoveryPort,
  Duration wait = const Duration(seconds: 2),
  List<InternetAddress>? targets,
}) async {
  final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  socket.broadcastEnabled = true;
  final found = <String, DiscoveryAnswer>{};
  final sub = socket.listen((event) {
    if (event != RawSocketEvent.read) return;
    final d = socket.receive();
    if (d == null) return;
    final a = DiscoveryAnswer.parse(utf8.decode(d.data, allowMalformed: true), d.address.address);
    if (a != null) found[a.id] = a;
  });
  final question = utf8.encode(_question);
  final to = targets ?? [InternetAddress('255.255.255.255'), ...await _subnetBroadcasts()];
  for (var round = 0; round < 3; round++) {
    for (final t in to) {
      try {
        socket.send(question, t, port);
      } catch (_) {}
    }
    await Future<void>.delayed(wait ~/ 3);
  }
  await sub.cancel();
  socket.close();
  return found.values.toList();
}

/// x.y.z.255 for each private IPv4 address of this machine (for routers
/// that drop 255.255.255.255).
Future<List<InternetAddress>> _subnetBroadcasts() async {
  try {
    final out = <InternetAddress>[];
    for (final ni in await NetworkInterface.list(type: InternetAddressType.IPv4)) {
      for (final a in ni.addresses) {
        final p = a.address.split('.');
        if (p.length == 4 && isPrivateIPv4(a.address)) out.add(InternetAddress('${p[0]}.${p[1]}.${p[2]}.255'));
      }
    }
    return out;
  } catch (_) {
    return const [];
  }
}

bool isPrivateIPv4(String ip) {
  final p = ip.split('.').map(int.tryParse).toList();
  if (p.length != 4 || p.any((e) => e == null)) return false;
  final a = p[0]!, b = p[1]!;
  return a == 10 || (a == 172 && b >= 16 && b <= 31) || (a == 192 && b == 168) || (a == 100 && b >= 64 && b <= 127);
}

/// The phone's own addresses, shown on its pairing screen.
Future<List<String>> localAddresses() async {
  try {
    return [
      for (final ni in await NetworkInterface.list(type: InternetAddressType.IPv4))
        for (final a in ni.addresses)
          if (!a.isLoopback) a.address,
    ];
  } catch (_) {
    return const [];
  }
}
