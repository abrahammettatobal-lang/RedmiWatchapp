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

  test('Mi Fitness encryption runs one keystream across the sorted fields and signs the full path', () {
    final sn = XiaomiCloud.signedNonce(ssec, nonce);
    final p = XiaomiCloud.encryptParams(
      'https://hlth.io.mi.com/app/v1/source/get_source_list',
      'POST',
      sn,
      nonce,
      {'data': '{"page_size":50,"status":1}'},
      ssec,
      signingPath: '/app/v1/source/get_source_list',
      sharedStream: true,
    );
    final cipher = Rc4(base64Decode(sn));
    expect(utf8.decode(cipher.crypt(base64Decode(p['data']!))), '{"page_size":50,"status":1}');
    final hash = XiaomiCloud.signWithPath('/app/v1/source/get_source_list', 'POST', sn, {
      'data': '{"page_size":50,"status":1}',
    });
    expect(utf8.decode(cipher.crypt(base64Decode(p['rc4_hash__']!))), hash);
    expect(
      p['signature'],
      XiaomiCloud.signWithPath('/app/v1/source/get_source_list', 'POST', sn, {
        'data': p['data']!,
        'rc4_hash__': p['rc4_hash__']!,
      }),
    );
  });

  test('finds a watch bound in Mi Fitness, with its key, without asking Mi Home', () async {
    final ssec2 = base64Encode(List.generate(16, (i) => 200 - i));
    final seen = <String>[];
    final client = MockClient((r) async {
      seen.add('${r.method} ${r.url.host}${r.url.path}');
      final path = r.url.path;
      if (path == '/pass/serviceLogin' && r.url.queryParameters['sid'] == 'miothealth') {
        expect(r.headers['Cookie'], contains('passToken=pt9'));
        return http.Response(
          '&&&START&&&${jsonEncode({'code': 0, 'ssecurity': ssec2, 'nonce': 5, 'location': 'https://sts-hlth.io.mi.com/healthapp/sts?d=2'})}',
          200,
        );
      }
      if (path == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"firma"}', 200);
      if (path == '/pass/serviceLoginAuth2') {
        return http.Response(
          '&&&START&&&${jsonEncode({'ssecurity': ssec, 'userId': 42, 'cUserId': 'cu42', 'passToken': 'pt9', 'location': 'https://sts.api.io.mi.com/sts?d=1'})}',
          200,
        );
      }
      if (r.url.host == 'sts.api.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=home1; Path=/'});
      }
      if (r.url.host == 'sts-hlth.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=hlth1; Path=/'});
      }
      if (r.url.host == 'hlth.io.mi.com' && path == '/app/v1/source/get_source_list') {
        expect(r.headers['Cookie'], contains('serviceToken=hlth1'));
        expect(r.headers['Cookie'], contains('cUserId=cu42'));
        expect(r.headers['Cookie'], isNot(contains('passToken')));
        final form = Uri.splitQueryString(r.body);
        final key = base64Decode(XiaomiCloud.signedNonce(ssec2, form['_nonce']!));
        expect(utf8.decode(Rc4(key).crypt(base64Decode(form['data']!))), '{"page_size":50,"status":1}');
        final body = {
          'code': 0,
          'result': {
            'list': [
              {
                'name': 'Redmi Watch 6',
                'model': 'xiaomi.watch.o66',
                'identifier': '987',
                'detail': jsonEncode({'mac': 'AA:BB:CC:DD:EE:01', 'encrypt_key': '0xFFEEDDCCBBAA99887766554433221100'}),
              },
            ],
          },
        };
        return http.Response(base64Encode(XiaomiCloud.rc4(key, utf8.encode(jsonEncode(body)))), 200);
      }
      return http.Response('', 404);
    });

    final cloud = XiaomiCloud(client: client, random: Random(2));
    expect(await cloud.loginWithPassword('abraham@example.com', 'secreto'), isA<LoginDone>());
    final devices = await cloud.devices(servers: ['us']);
    expect(devices, hasLength(1));
    expect(devices.single.bleKey, 'ffeeddccbbaa99887766554433221100');
    expect(devices.single.server, 'fitness');
    expect(devices.single.hasMac('aa:bb:cc:dd:ee:01'), isTrue);
    expect(seen.where((s) => s.contains('api.io.mi.com/app')), isEmpty);
    expect(cloud.report.join('\n'), contains('1 dispositivos'));
    expect(cloud.report.join('\n'), isNot(contains('ffeedd')));
  });

  test('when nothing is found, the report says what each service answered', () async {
    final client = MockClient((r) async {
      final path = r.url.path;
      if (path == '/pass/serviceLogin' && r.url.queryParameters['sid'] == 'miothealth') {
        return http.Response('&&&START&&&{"code":70016}', 200);
      }
      if (path == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"firma"}', 200);
      if (path == '/pass/serviceLoginAuth2') {
        return http.Response(
          '&&&START&&&${jsonEncode({'ssecurity': ssec, 'userId': 42, 'location': 'https://sts.api.io.mi.com/sts?d=1'})}',
          200,
        );
      }
      if (r.url.host == 'sts.api.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=home1; Path=/'});
      }
      return http.Response('nope', 401);
    });
    final cloud = XiaomiCloud(client: client, random: Random(3));
    expect(await cloud.loginWithPassword('a@example.com', 'secreto'), isA<LoginDone>());
    expect(await cloud.devices(servers: ['us']), isEmpty);
    final text = cloud.report.join('\n');
    expect(text, contains('Mi Fitness: Xiaomi no abrió la sesión (code 70016'));
    expect(text, contains('Mi Home us /v2/homeroom/gethome: HTTP 401'));
    expect(text, isNot(contains('home1')));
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

  test('shows the captcha first, sends its cookie back, and accepts the right answer', () async {
    final auth2 = <http.Request>[];
    var images = 0;
    final client = MockClient((r) async {
      final p = r.url.path;
      if (p == '/pass/serviceLogin') return http.Response('&&&START&&&{"_sign":"x"}', 200);
      if (p == '/pass/getCode') {
        images++;
        return http.Response.bytes(
          [0x89, 0x50, 0x4e, 0x47, images],
          200,
          headers: {'set-cookie': 'ick=ick$images; Path=/'},
        );
      }
      if (p == '/pass/serviceLoginAuth2') {
        auth2.add(r);
        final code = r.url.queryParameters['captCode'];
        if (code == null) {
          // What Xiaomi really sends: 87001 together with the captcha address.
          return http.Response('&&&START&&&{"code":87001,"captchaUrl":"/pass/getCode?icodeType=login"}', 200);
        }
        if (code != 'Ab3d' || !(r.headers['Cookie'] ?? '').contains('ick=ick$images')) {
          return http.Response('&&&START&&&{"code":87001,"captchaUrl":"/pass/getCode?icodeType=login"}', 200);
        }
        return http.Response(
          '&&&START&&&${jsonEncode({'ssecurity': ssec, 'userId': 1, 'location': 'https://sts.api.io.mi.com/sts?d=1'})}',
          200,
        );
      }
      if (r.url.host == 'sts.api.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=t; Path=/'});
      }
      return http.Response('', 404);
    });
    final cloud = XiaomiCloud(client: client);

    final first = await cloud.loginWithPassword('a', 'secreto');
    expect(first, isA<NeedCaptcha>());
    expect((first as NeedCaptcha).wrongCode, isFalse);
    expect(first.image, isNotEmpty);

    final wrong = await cloud.submitCaptcha('nope');
    expect(wrong, isA<NeedCaptcha>());
    expect((wrong as NeedCaptcha).wrongCode, isTrue);

    final fresh = await cloud.refreshCaptcha();
    expect(fresh, isA<NeedCaptcha>());
    expect(images, 3);

    final done = await cloud.submitCaptcha(' Ab3d ');
    expect(done, isA<LoginDone>());
    expect(cloud.loggedIn, isTrue);
    expect(auth2.last.url.queryParameters['captCode'], 'Ab3d');
  });

  test('QR login finishes when the phone approves, after a few empty polls', () async {
    var polls = 0;
    final client = MockClient((r) async {
      final p = r.url.path;
      if (p == '/longPolling/loginUrl') {
        return http.Response(
          '&&&START&&&{"qr":"https://account.xiaomi.com/qr.png","lp":"https://lp.account.xiaomi.com/lp/s?d=1",'
          '"loginUrl":"https://account.xiaomi.com/longPolling/login?ticket=1","timeout":60}',
          200,
        );
      }
      if (p == '/qr.png') return http.Response.bytes([1, 2, 3], 200);
      if (r.url.host == 'lp.account.xiaomi.com') {
        polls++;
        if (polls < 3) return http.Response('&&&START&&&{"code":0}', 200);
        return http.Response(
          '&&&START&&&${jsonEncode({'ssecurity': ssec, 'userId': 5, 'location': 'https://sts.api.io.mi.com/sts?d=2'})}',
          200,
        );
      }
      if (r.url.host == 'sts.api.io.mi.com') {
        return http.Response('ok', 200, headers: {'set-cookie': 'serviceToken=q; Path=/'});
      }
      return http.Response('', 404);
    });
    final cloud = XiaomiCloud(client: client);
    final qr = await cloud.startQrLogin();
    expect(qr.image, [1, 2, 3]);
    expect(qr.loginUrl, startsWith('https://account.xiaomi.com/'));
    expect(await qr.done, isA<LoginDone>());
    expect(polls, 3);
    expect(cloud.loggedIn, isTrue);
  });
}
