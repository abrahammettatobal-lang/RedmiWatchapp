// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Signs in to the user's own Xiaomi account and reads the key of their watch
// from Xiaomi's cloud, so the app works without Mi Fitness.
//
// The flow follows the publicly documented, MIT-licensed "Xiaomi Cloud Tokens
// Extractor" by Piotr Machowski
// (https://github.com/PiotrMachowski/Xiaomi-cloud-tokens-extractor), which
// Gadgetbridge recommends for getting the auth key of Xiaomi wearables. This
// is a new Dart implementation of that protocol, not a copy of its code.
//
// Privacy: the password is turned into the hash that Xiaomi's login expects
// right away, kept in memory only until the login finishes, and never saved
// or logged. Nothing from the cloud session is saved either: only the watch
// key the user picks, which goes to the system's secure storage.

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

/// One device registered in the user's Xiaomi account.
class CloudDevice {
  const CloudDevice({
    required this.did,
    required this.name,
    required this.model,
    required this.mac,
    required this.server,
    this.bleKey,
  });

  final String did;
  final String name;
  final String model;
  final String mac;
  final String server;

  /// The key the cloud keeps for a Bluetooth device. For Xiaomi wearables
  /// this is the 32-character auth key the watch protocol needs.
  final String? bleKey;

  bool get looksLikeWatch {
    final s = '$name $model'.toLowerCase();
    return s.contains('watch') || s.contains('band') || s.contains('wear') || s.contains('hlth');
  }

  /// True when [otherMac] is this device's Bluetooth address.
  bool hasMac(String otherMac) => _normMac(mac) == _normMac(otherMac) && mac.isNotEmpty;

  static String _normMac(String m) => m.replaceAll(RegExp('[^0-9a-fA-F]'), '').toUpperCase();
}

/// What the login needs next.
sealed class LoginStep {
  const LoginStep();
}

class LoginDone extends LoginStep {
  const LoginDone();
}

/// Xiaomi wants the characters from [image] typed in. [wrongCode] is true
/// when the previous attempt had the wrong characters.
class NeedCaptcha extends LoginStep {
  const NeedCaptcha(this.image, {this.wrongCode = false});
  final Uint8List image;
  final bool wrongCode;
}

/// Xiaomi emailed a verification code to the account's address.
class NeedEmailCode extends LoginStep {
  const NeedEmailCode();
}

class LoginFailed extends LoginStep {
  const LoginFailed(this.message);
  final String message;
}

/// A QR login in progress: show [image] (or open [loginUrl]) and await [done].
class QrLogin {
  QrLogin(this.image, this.loginUrl, this.done);
  final Uint8List image;
  final String loginUrl;
  final Future<LoginStep> done;
}

class XiaomiCloudException implements Exception {
  const XiaomiCloudException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Regions where Xiaomi keeps accounts. Mexican accounts are usually on "us".
const xiaomiServers = ['us', 'de', 'sg', 'i2', 'in', 'ru', 'tw', 'cn'];

const xiaomiServerNames = {
  'us': 'Estados Unidos / América',
  'de': 'Europa',
  'sg': 'Singapur',
  'i2': 'India (2)',
  'in': 'India',
  'ru': 'Rusia',
  'tw': 'Taiwán',
  'cn': 'China',
};

class XiaomiCloud {
  XiaomiCloud({http.Client? client, Random? random})
    : _client = client ?? http.Client(),
      _rng = random ?? Random.secure() {
    _agent = _makeAgent();
    _deviceId = String.fromCharCodes(List.generate(6, (_) => 97 + _rng.nextInt(26)));
    _cookies['sdkVersion'] = 'accountsdk-18.8.15';
    _cookies['deviceId'] = _deviceId;
  }

  final http.Client _client;
  final Random _rng;
  late final String _agent;
  late final String _deviceId;
  final _cookies = <String, String>{};

  String? _user;
  String? _passwordHash; // only while a login is in progress
  String? _sign;
  String? _ssecurity;
  String? _userId;
  String? _serviceToken;
  String? _notificationUrl;
  String? _context;
  String? _captchaUrl;

  bool get loggedIn => _ssecurity != null && _serviceToken != null;

  void _clearSecrets() => _passwordHash = null;

  /// Forgets the cloud session. Call when the key was saved.
  void close() {
    _clearSecrets();
    _ssecurity = null;
    _serviceToken = null;
    _cookies.removeWhere((k, _) => k != 'sdkVersion' && k != 'deviceId');
    _client.close();
  }

  // ---------------------------------------------------------------- login

  Future<LoginStep> loginWithPassword(String user, String password) async {
    _user = user.trim();
    _passwordHash = md5.convert(utf8.encode(password)).toString().toUpperCase();
    try {
      final r = await _get(
        Uri.parse('https://account.xiaomi.com/pass/serviceLogin?sid=xiaomiio&_json=true'),
        extraCookies: {'userId': _user!},
      );
      if (r.statusCode != 200) return const LoginFailed('Xiaomi no respondió al iniciar sesión.');
      final j = _json(r.body);
      if (j['ssecurity'] != null) {
        _takeLogin(j);
        return await _finish(j['location'] as String?);
      }
      _sign = j['_sign'] as String?;
      if (_sign == null) return const LoginFailed('No reconozco esa cuenta de Xiaomi.');
      return await _auth2({});
    } on XiaomiCloudException catch (e) {
      _clearSecrets();
      return LoginFailed(e.message);
    } catch (e) {
      _clearSecrets();
      return LoginFailed('No pude hablar con Xiaomi: $e');
    }
  }

  /// Sends the characters of the captcha. They are case-sensitive.
  Future<LoginStep> submitCaptcha(String code) => _guard(() => _auth2({'captCode': code.trim()}));

  /// Asks Xiaomi for a new captcha image (same login).
  Future<LoginStep> refreshCaptcha() => _guard(() async {
    final url = _captchaUrl;
    if (url == null) return const LoginFailed('Vuelve a escribir tu contraseña.');
    return _captcha(url, wrongCode: false);
  });

  Future<LoginStep> _guard(Future<LoginStep> Function() step) async {
    try {
      return await step();
    } on XiaomiCloudException catch (e) {
      return LoginFailed(e.message);
    } catch (e) {
      return LoginFailed('No pude hablar con Xiaomi: $e');
    }
  }

  /// Downloads the captcha. The answer sets the "ick" cookie, which the
  /// retry has to send back, so it goes through the same cookie jar.
  Future<LoginStep> _captcha(String url, {required bool wrongCode}) async {
    final full = url.startsWith('/') ? 'https://account.xiaomi.com$url' : url;
    _captchaUrl = full;
    final img = await _send('GET', Uri.parse(full));
    if (img.statusCode != 200 || img.bodyBytes.isEmpty) {
      return const LoginFailed('Xiaomi pidió un captcha, pero no pude descargar la imagen. Prueba con el código QR.');
    }
    return NeedCaptcha(img.bodyBytes, wrongCode: wrongCode);
  }

  Future<LoginStep> _auth2(Map<String, String> extra) async {
    final hash = _passwordHash;
    if (hash == null || _sign == null || _user == null) {
      return const LoginFailed('Vuelve a escribir tu contraseña.');
    }
    final fields = {
      'sid': 'xiaomiio',
      'hash': hash,
      'callback': 'https://sts.api.io.mi.com/sts',
      'qs': '%3Fsid%3Dxiaomiio%26_json%3Dtrue',
      'user': _user!,
      '_sign': _sign!,
      '_json': 'true',
      ...extra,
    };
    final r = await _send(
      'POST',
      Uri.parse('https://account.xiaomi.com/pass/serviceLoginAuth2').replace(queryParameters: fields),
    );
    if (r.statusCode != 200) {
      _clearSecrets();
      return LoginFailed('Xiaomi rechazó el inicio de sesión (HTTP ${r.statusCode}).');
    }
    final j = _json(r.body);
    final triedCaptcha = extra.containsKey('captCode');
    // Xiaomi answers code 87001 *together with* captchaUrl when it first asks
    // for a captcha, so the image comes first. 87001 alone after an answer
    // means the characters were wrong.
    final captcha = j['captchaUrl'] as String?;
    if (captcha != null && captcha.isNotEmpty && captcha != 'null') {
      return _captcha(captcha, wrongCode: triedCaptcha);
    }
    if (j['code'] == 87001) {
      final url = _captchaUrl;
      if (url != null) return _captcha(url, wrongCode: triedCaptcha);
      return const LoginFailed('Xiaomi pidió un captcha sin mandar la imagen. Prueba con el código QR.');
    }
    final sec = j['ssecurity']?.toString() ?? '';
    if (sec.length > 4) {
      _takeLogin(j);
      return _finish(j['location'] as String?);
    }
    final notification = j['notificationUrl'] as String?;
    if (notification != null) return _startEmail(notification);
    _clearSecrets();
    return const LoginFailed('Cuenta o contraseña incorrectas.');
  }

  void _takeLogin(Map<String, Object?> j) {
    _clearSecrets();
    _ssecurity = j['ssecurity'] as String?;
    _userId = j['userId']?.toString();
  }

  Future<LoginStep> _finish(String? location) async {
    if (location == null || location.isEmpty) return const LoginFailed('Xiaomi no me dio la sesión.');
    await _send('GET', Uri.parse(location), follow: true);
    _serviceToken = _cookies['serviceToken'];
    if (_serviceToken == null) return const LoginFailed('Xiaomi no me dio la sesión.');
    _userId ??= _cookies['userId'];
    return const LoginDone();
  }

  // Two-step verification by email.
  Future<LoginStep> _startEmail(String notificationUrl) async {
    _notificationUrl = notificationUrl;
    await _send('GET', Uri.parse(notificationUrl), follow: true);
    _context = Uri.parse(notificationUrl).queryParameters['context'];
    if (_context == null) return const LoginFailed('Xiaomi pidió una verificación que no reconozco.');
    await _send(
      'GET',
      Uri.parse('https://account.xiaomi.com/identity/list')
          .replace(queryParameters: {'sid': 'xiaomiio', 'context': _context!, '_locale': 'es_ES'}),
    );
    final r = await _send(
      'POST',
      Uri.parse('https://account.xiaomi.com/identity/auth/sendEmailTicket').replace(
        queryParameters: {
          '_dc': '${DateTime.now().millisecondsSinceEpoch}',
          'sid': 'xiaomiio',
          'context': _context!,
          'mask': '0',
          '_locale': 'es_ES',
        },
      ),
      form: {'retry': '0', 'icode': '', '_json': 'true', 'ick': _cookies['ick'] ?? ''},
    );
    if (r.statusCode != 200) return const LoginFailed('Xiaomi no pudo mandar el código a tu correo.');
    return const NeedEmailCode();
  }

  Future<LoginStep> submitEmailCode(String code) async {
    final context = _context;
    if (context == null || _notificationUrl == null) return const LoginFailed('Vuelve a iniciar sesión.');
    final r = await _send(
      'POST',
      Uri.parse('https://account.xiaomi.com/identity/auth/verifyEmail').replace(
        queryParameters: {
          '_flag': '8',
          '_json': 'true',
          'sid': 'xiaomiio',
          'context': context,
          'mask': '0',
          '_locale': 'es_ES',
        },
      ),
      form: {'_flag': '8', 'ticket': code.trim(), 'trust': 'false', '_json': 'true', 'ick': _cookies['ick'] ?? ''},
    );
    if (r.statusCode != 200) return const LoginFailed('El código no es correcto o ya venció.');
    String? finish;
    try {
      finish = _json(r.body)['location'] as String?;
    } catch (_) {
      finish =
          r.headers['location'] ??
          RegExp(r'''https://account\.xiaomi\.com/identity/result/check\?[^"']+''').firstMatch(r.body)?.group(0);
    }
    if (finish == null) {
      final r0 = await _send(
        'GET',
        Uri.parse('https://account.xiaomi.com/identity/result/check')
            .replace(queryParameters: {'sid': 'xiaomiio', 'context': context, '_locale': 'es_ES'}),
      );
      finish = r0.headers['location'];
    }
    if (finish == null) return const LoginFailed('Xiaomi no terminó la verificación.');
    var end = finish;
    if (finish.contains('identity/result/check')) {
      final r1 = await _send('GET', Uri.parse(finish));
      end = r1.headers['location'] ?? '';
    }
    if (end.isEmpty) return const LoginFailed('Xiaomi no terminó la verificación.');
    var r2 = await _send('GET', Uri.parse(end));
    if (r2.statusCode == 200 && r2.body.contains('Xiaomi Account - Tips')) r2 = await _send('GET', Uri.parse(end));
    final pragma = r2.headers['extension-pragma'];
    if (pragma != null) {
      try {
        _ssecurity = (jsonDecode(pragma) as Map<String, Object?>)['ssecurity'] as String?;
      } catch (_) {}
    }
    if (_ssecurity == null) return const LoginFailed('Xiaomi no me dio la sesión después del código.');
    var sts = r2.headers['location'];
    if (sts == null) {
      final i = r2.body.indexOf('https://sts.api.io.mi.com/sts');
      if (i >= 0) {
        final j = r2.body.indexOf('"', i);
        sts = r2.body.substring(i, j < 0 ? min(r2.body.length, i + 300) : j);
      }
    }
    if (sts == null) return const LoginFailed('Xiaomi no me dio la sesión después del código.');
    _clearSecrets();
    return _finish(sts);
  }

  /// Login by scanning a QR code with a phone that is already signed in to
  /// the Xiaomi account. No password is typed at all.
  Future<QrLogin> startQrLogin() async {
    final r = await _send(
      'GET',
      Uri.parse('https://account.xiaomi.com/longPolling/loginUrl').replace(
        queryParameters: {
          '_qrsize': '480',
          'qs': '%3Fsid%3Dxiaomiio%26_json%3Dtrue',
          'callback': 'https://sts.api.io.mi.com/sts',
          '_hasLogo': 'false',
          'sid': 'xiaomiio',
          'serviceParam': '',
          '_locale': 'es_ES',
          '_dc': '${DateTime.now().millisecondsSinceEpoch}',
        },
      ),
    );
    final j = _json(r.body);
    final qr = j['qr'] as String?;
    final lp = j['lp'] as String?;
    if (r.statusCode != 200 || qr == null || lp == null) {
      throw const XiaomiCloudException('Xiaomi no me dio el código QR.');
    }
    final timeout = Duration(seconds: (j['timeout'] as num?)?.toInt() ?? 300);
    final img = await _send('GET', Uri.parse(qr));
    Future<LoginStep> poll() async {
      final until = DateTime.now().add(timeout);
      while (DateTime.now().isBefore(until)) {
        http.Response p;
        try {
          p = await _send('GET', Uri.parse(lp)).timeout(const Duration(seconds: 30));
        } on TimeoutException {
          continue; // long polling: no answer yet
        } catch (_) {
          await Future<void>.delayed(const Duration(seconds: 2));
          continue;
        }
        if (p.statusCode != 200) {
          await Future<void>.delayed(const Duration(seconds: 2));
          continue;
        }
        Map<String, Object?> d;
        try {
          d = _json(p.body);
        } catch (_) {
          continue;
        }
        if (d['ssecurity'] == null) continue;
        _takeLogin(d);
        return _finish(d['location'] as String?);
      }
      return const LoginFailed('Se acabó el tiempo para escanear el código.');
    }

    return QrLogin(img.bodyBytes, (j['loginUrl'] as String?) ?? '', poll());
  }

  // ---------------------------------------------------------------- devices

  /// Lists the account's devices on each server, with the Bluetooth key of
  /// each Bluetooth device. Servers that fail are skipped.
  Future<List<CloudDevice>> devices({List<String> servers = xiaomiServers}) async {
    if (!loggedIn) throw const XiaomiCloudException('Primero inicia sesión.');
    final out = <CloudDevice>[];
    for (final server in servers) {
      try {
        out.addAll(await _devicesOn(server));
      } catch (_) {
        // That region has nothing for this account, or it is unreachable.
      }
    }
    return out;
  }

  Future<List<CloudDevice>> _devicesOn(String server) async {
    final homes = <(Object, Object)>[];
    final h = await _api(server, '/v2/homeroom/gethome', {
      'data': '{"fg": true, "fetch_share": true, "fetch_share_dev": true, "limit": 300, "app_ver": 7}',
    });
    for (final home in _list(_map(h?['result'])?['homelist'])) {
      homes.add((home['id']!, _userId ?? ''));
    }
    final cnt = await _api(server, '/v2/user/get_device_cnt', {'data': '{ "fetch_own": true, "fetch_share": true}'});
    for (final home in _list(_map(_map(cnt?['result'])?['share'])?['share_family'])) {
      homes.add((home['home_id']!, home['home_owner']!));
    }
    final out = <CloudDevice>[];
    for (final (id, owner) in homes) {
      final d = await _api(server, '/v2/home/home_device_list', {
        'data':
            '{"home_owner": $owner,"home_id": $id,  "limit": 200,  "get_split_device": true, "support_smart_home": true}',
      });
      for (final dev in _list(_map(d?['result'])?['device_info'])) {
        final did = dev['did']?.toString() ?? '';
        String? key;
        if (did.contains('blt')) {
          final b = await _api(server, '/v2/device/blt_get_beaconkey', {'data': '{"did":"$did","pdid":1}'});
          key = _map(b?['result'])?['beaconkey']?.toString();
        }
        out.add(
          CloudDevice(
            did: did,
            name: dev['name']?.toString() ?? '',
            model: dev['model']?.toString() ?? '',
            mac: dev['mac']?.toString() ?? '',
            server: server,
            bleKey: key,
          ),
        );
      }
    }
    return out;
  }

  static Map<String, Object?>? _map(Object? o) => o is Map ? o.cast<String, Object?>() : null;
  static List<Map<String, Object?>> _list(Object? o) => o is List
      ? [
          for (final e in o)
            if (e is Map) e.cast<String, Object?>(),
        ]
      : const [];

  Future<Map<String, Object?>?> _api(String server, String path, Map<String, String> params) async {
    final url = 'https://${server == 'cn' ? '' : '$server.'}api.io.mi.com/app$path';
    final nonce = makeNonce(_rng, DateTime.now());
    final signed = signedNonce(_ssecurity!, nonce);
    final fields = encryptParams(url, 'POST', signed, nonce, params, _ssecurity!);
    final r = await _send(
      'POST',
      Uri.parse(url).replace(queryParameters: fields),
      headers: {
        'Accept-Encoding': 'identity',
        'x-xiaomi-protocal-flag-cli': 'PROTOCAL-HTTP2',
        'MIOT-ENCRYPT-ALGORITHM': 'ENCRYPT-RC4',
      },
      extraCookies: {
        'userId': _userId ?? '',
        'yetAnotherServiceToken': _serviceToken ?? '',
        'serviceToken': _serviceToken ?? '',
        'locale': 'es_MX',
        'timezone': 'GMT-06:00',
        'is_daylight': '0',
        'dst_offset': '0',
        'channel': 'MI_APP_STORE',
      },
    );
    if (r.statusCode != 200) return null;
    final plain = rc4(base64Decode(signedNonce(_ssecurity!, fields['_nonce']!)), base64Decode(r.body.trim()));
    return jsonDecode(utf8.decode(plain)) as Map<String, Object?>;
  }

  // ---------------------------------------------------------------- http

  Future<http.Response> _get(Uri uri, {Map<String, String> extraCookies = const {}}) =>
      _send('GET', uri, extraCookies: extraCookies);

  Future<http.Response> _send(
    String method,
    Uri uri, {
    Map<String, String>? form,
    Map<String, String> headers = const {},
    Map<String, String> extraCookies = const {},
    bool follow = false,
  }) async {
    var current = uri;
    for (var hop = 0; hop < 6; hop++) {
      final req = http.Request(hop == 0 ? method : 'GET', current)
        ..followRedirects = false
        ..headers['User-Agent'] = _agent
        ..headers.addAll(headers);
      if (hop == 0 && form != null) {
        req.bodyFields = form;
      } else {
        req.headers['Content-Type'] = 'application/x-www-form-urlencoded';
      }
      final cookies = {..._cookies, ...extraCookies};
      if (cookies.isNotEmpty) req.headers['Cookie'] = cookies.entries.map((e) => '${e.key}=${e.value}').join('; ');
      final res = await http.Response.fromStream(await _client.send(req));
      _storeCookies(res.headers['set-cookie']);
      final loc = res.headers['location'];
      if (!follow || !res.isRedirect || loc == null) return res;
      current = current.resolve(loc);
    }
    throw const XiaomiCloudException('Xiaomi me mandó a demasiadas páginas seguidas.');
  }

  void _storeCookies(String? header) {
    if (header == null) return;
    for (final part in header.split(RegExp(r',(?=\s*[A-Za-z0-9_\-]+=)'))) {
      final kv = part.split(';').first.trim();
      final i = kv.indexOf('=');
      if (i <= 0) continue;
      final name = kv.substring(0, i);
      final value = kv.substring(i + 1);
      if (value.isEmpty || value == 'EXPIRED') {
        _cookies.remove(name);
      } else {
        _cookies[name] = value;
      }
    }
  }

  static Map<String, Object?> _json(String body) =>
      jsonDecode(body.replaceFirst('&&&START&&&', '')) as Map<String, Object?>;

  String _makeAgent() {
    final id = String.fromCharCodes(List.generate(13, (_) => 65 + _rng.nextInt(5)));
    final text = String.fromCharCodes(List.generate(18, (_) => 97 + _rng.nextInt(26)));
    return '$text-$id APP/com.xiaomi.mihome APPV/10.5.201';
  }

  // ---------------------------------------------------------------- crypto (public for tests)

  /// 8 random bytes followed by the minute counter, base64.
  static String makeNonce(Random rng, DateTime now) {
    final b = Uint8List(12);
    for (var i = 0; i < 8; i++) {
      b[i] = rng.nextInt(256);
    }
    final minutes = now.millisecondsSinceEpoch ~/ 60000;
    ByteData.sublistView(b).setUint32(8, minutes);
    return base64Encode(b);
  }

  static String signedNonce(String ssecurity, String nonce) =>
      base64Encode(sha256.convert([...base64Decode(ssecurity), ...base64Decode(nonce)]).bytes);

  static String encSignature(String url, String method, String signedNonce, Map<String, String> params) {
    final path = url.split('com')[1].replaceFirst('/app/', '/');
    final parts = [method.toUpperCase(), path, for (final e in params.entries) '${e.key}=${e.value}', signedNonce];
    return base64Encode(sha1.convert(utf8.encode(parts.join('&'))).bytes);
  }

  static Map<String, String> encryptParams(
    String url,
    String method,
    String signedNonce,
    String nonce,
    Map<String, String> params,
    String ssecurity,
  ) {
    final p = Map<String, String>.of(params);
    p['rc4_hash__'] = encSignature(url, method, signedNonce, p);
    final key = base64Decode(signedNonce);
    for (final k in p.keys.toList()) {
      p[k] = base64Encode(rc4(key, utf8.encode(p[k]!)));
    }
    p['signature'] = encSignature(url, method, signedNonce, p);
    p['ssecurity'] = ssecurity;
    p['_nonce'] = nonce;
    return p;
  }

  /// RC4 that drops the first [drop] bytes of keystream, as Xiaomi's API does.
  static Uint8List rc4(List<int> key, List<int> data, {int drop = 1024}) {
    final s = List<int>.generate(256, (i) => i);
    var j = 0;
    for (var i = 0; i < 256; i++) {
      j = (j + s[i] + key[i % key.length]) & 0xff;
      final t = s[i];
      s[i] = s[j];
      s[j] = t;
    }
    var i = 0;
    j = 0;
    int next() {
      i = (i + 1) & 0xff;
      j = (j + s[i]) & 0xff;
      final t = s[i];
      s[i] = s[j];
      s[j] = t;
      return s[(s[i] + s[j]) & 0xff];
    }

    for (var k = 0; k < drop; k++) {
      next();
    }
    final out = Uint8List(data.length);
    for (var k = 0; k < data.length; k++) {
      out[k] = data[k] ^ next();
    }
    return out;
  }
}
