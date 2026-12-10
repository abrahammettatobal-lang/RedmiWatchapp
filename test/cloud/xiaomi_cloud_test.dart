// SPDX-License-Identifier: AGPL-3.0-or-later
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:metta_watch/core/cloud/xiaomi_cloud.dart';

String _hex(List<int> b) => b.map((e) => e.toRadixString(16).padLeft(2, '0')).join();

void main() {
  final ssec = base64Encode(List.generate(16, (i) => i));
  final nonce = base64Encode(List.generate(12, (i) => 100 + i));

  test('RC4 matches the published test vector', () {
    expect(_hex(XiaomiCloud.rc4(utf8.encode('Key'), utf8.encode('Plaintext'), drop: 0)), 'bbf316e8d940af0ad3');
  });

  test('signed nonce and encrypted parameters match a reference implementation', () {
    final sn = XiaomiCloud.signedNonce(ssec, nonce);
    expect(sn, '+JfC+ScjV+jXa9PgCRtBpAfTWAAwPFTV0LabBt47GcA=');
    final p = XiaomiCloud.encryptParams('https://us.api.io.mi.com/app/v2/device/blt_get_beaconkey', 'POST', sn, nonce, {
      'data': '{"did":"blt.1","pdid":1}',
    }, ssec);
    expect(p['data'], 'cBCJvoKFz2dVTSd4APdWH6zq/+1QD2O2');
    expect(p['rc4_hash__'], 'b1ur59CIkTNlZB0ERLAoZJjE1LtKRheFNyS3eg==');
    expect(p['signature'], 'lLWlFQhLhhp+cuPSH6RYuWCE95g=');
    expect(p['_nonce'], nonce);
  });

  test('password login, then reads the watch key; the password never leaves as text', () async {
    final seen = <String>[];
    String reply(http.Request r, Map<String, Object?> body) {
      final n = r.url.queryParameters['_nonce']!;
      final key = base64Decode(XiaomiCloud.signedNonce(ssec, n));
      return base64Encode(XiaomiCloud.rc4(key, utf8.encode(jsonEncode(body))));
    }

    final client = MockClient((r) async {
      seen.add('${r.method} ${r.url} ${r.headers} ${r.body}');
      final path = r.url.path;
      if (path == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"firma"}', 200);
      if (path == '/pass/serviceLoginAuth2') {
        final hash = md5.convert(utf8.encode('secreto')).toString().toUpperCase();
        if (r.url.queryParameters['hash'] != hash || r.url.queryParameters['_sign'] != 'firma') {
          return http.Response('&&&START&&&{"code":70016}', 200);
        }
        return http.Response(
          '&&&START&&&${jsonEncode({'ssecurity': ssec, 'userId': 42, 'location': 'https://sts.api.io.mi.com/sts?d=1'})}',
          200,
        );
      }
      if (r.url.host == 'sts.api.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=tok123; Path=/; Domain=.mi.com'});
      }
      if (r.url.host == 'us.api.io.mi.com') {
        expect(r.headers['Cookie'], contains('serviceToken=tok123'));
        return switch (path) {
          '/app/v2/homeroom/gethome' => http.Response(
            reply(r, {
              'result': {
                'homelist': [
                  {'id': 7},
                ],
              },
            }),
            200,
          ),
          '/app/v2/user/get_device_cnt' => http.Response(
            reply(r, {
              'result': {
                'share': {'share_family': []},
              },
            }),
            200,
          ),
          '/app/v2/home/home_device_list' => http.Response(
            reply(r, {
              'result': {
                'device_info': [
                  {
                    'did': 'blt.3.abc',
                    'name': 'Redmi Watch 6',
                    'model': 'xiaomi.watch.o66',
                    'mac': 'AA:BB:CC:DD:EE:FF',
                  },
                  {'did': '123456', 'name': 'Foco', 'model': 'yeelink.light', 'mac': ''},
                ],
              },
            }),
            200,
          ),
          '/app/v2/device/blt_get_beaconkey' => http.Response(
            reply(r, {
              'result': {'beaconkey': '00112233445566778899aabbccddeeff'},
            }),
            200,
          ),
          _ => http.Response('', 404),
        };
      }
      return http.Response('', 404);
    });

    final cloud = XiaomiCloud(client: client, random: Random(1));
    final step = await cloud.loginWithPassword('abraham@example.com', 'secreto');
    expect(step, isA<LoginDone>());
    expect(cloud.loggedIn, isTrue);

    final devices = await cloud.devices(servers: ['us', 'de']);
    expect(devices, hasLength(2));
    final watch = devices.firstWhere((d) => d.hasMac('aa-bb-cc-dd-ee-ff'));
    expect(watch.looksLikeWatch, isTrue);
    expect(watch.bleKey, '00112233445566778899aabbccddeeff');
    expect(devices.last.bleKey, isNull);
    expect(seen.join('\n'), isNot(contains('secreto')));
  });

  test('a wrong password gives a clear message', () async {
    final client = MockClient((r) async {
      if (r.url.path == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"x"}', 200);
      return http.Response('&&&START&&&{"code":70016,"desc":"bad"}', 200);
    });
    final step = await XiaomiCloud(client: client).loginWithPassword('a', 'b');
    expect(step, isA<LoginFailed>());
    expect((step as LoginFailed).message, contains('contraseña'));
  });

  test('asks for the emailed code when Xiaomi wants two-step verification', () async {
    final client = MockClient((r) async {
      final p = r.url.path;
      if (p == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"x"}', 200);
      if (p == '/pass/serviceLoginAuth2') {
        return http.Response(
          '&&&START&&&{"notificationUrl":"https://account.xiaomi.com/identity/authStart?context=ctx1"}',
          200,
        );
      }
      return http.Response('{}', 200);
    });
    final step = await XiaomiCloud(client: client).loginWithPassword('a', 'b');
    expect(step, isA<NeedEmailCode>());
  });
}
