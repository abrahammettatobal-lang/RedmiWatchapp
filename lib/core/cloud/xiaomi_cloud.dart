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
import 'dart:io' show SocketException;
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
  'fitness': 'Mi Fitness',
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
  String? _cUserId;
  String? _passToken;
  final _report = <String>[];

  /// What Xiaomi answered while looking for devices, one line per call, for
  /// when no watch shows up. It never holds a key, token or password.
  List<String> get report => List.unmodifiable(_report);

  void _note(String line) => _report.add(line);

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
    _cUserId = j['cUserId']?.toString() ?? _cUserId;
    final pass = j['passToken']?.toString();
    if (pass != null && pass.isNotEmpty) _passToken = pass;
  }

  Future<LoginStep> _finish(String? location) async {
    if (location == null || location.isEmpty) return const LoginFailed('Xiaomi no me dio la sesión.');
    await _send('GET', Uri.parse(location), follow: true);
    _serviceToken = _cookies['serviceToken'];
    if (_serviceToken == null) return const LoginFailed('Xiaomi no me dio la sesión.');
    _userId ??= _cookies['userId'];
    _cUserId ??= _cookies['cUserId'];
    _passToken ??= _cookies['passToken'];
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

  /// Lists the account's devices with the Bluetooth key of each one.
  ///
  /// Watches and bands bound in Mi Fitness live in Xiaomi's health service,
  /// not in Mi Home, so that list comes first. Mi Home is read too when Mi
  /// Fitness has nothing with a key. Servers that fail are skipped, and what
  /// each one answered goes to [report].
  Future<List<CloudDevice>> devices({List<String> servers = xiaomiServers}) async {
    if (!loggedIn) throw const XiaomiCloudException('Primero inicia sesión.');
    _report.clear();
    final out = <CloudDevice>[];
    try {
      out.addAll(await _fitnessDevices(servers));
    } catch (e) {
      _note('Mi Fitness: error ${_short(e)}');
    }
    if (out.any((d) => (d.bleKey ?? '').isNotEmpty)) return out;
    for (final server in servers) {
      try {
        final found = await _devicesOn(server);
        _note('Mi Home $server: ${found.length} dispositivos${_models(found)}');
        out.addAll(found);
      } catch (e) {
        _note('Mi Home $server: error ${_short(e)}');
      }
    }
    return out;
  }

  static String _models(List<CloudDevice> found) {
    if (found.isEmpty) return '';
    final withKey = found.where((d) => (d.bleKey ?? '').isNotEmpty).length;
    final names = found.map((d) => d.model.isEmpty ? d.name : d.model).toSet().take(6).join(', ');
    return ' ($names; $withKey con llave)';
  }

  static String _short(Object e) {
    final t = e.toString().replaceAll(RegExp(r'\s+'), ' ');
    return t.length > 160 ? '${t.substring(0, 160)}…' : t;
  }

  // ---------------------------------------------------------------- Mi Fitness

  static const _healthPath = '/app/v1/source/get_source_list';
  static const _keyFields = ['encrypt_key', 'encryptKey', 'auth_key', 'authKey', 'token'];

  Future<List<CloudDevice>> _fitnessDevices(List<String> servers) async {
    final session = await _fitnessLogin();
    if (session == null) return const [];
    final (sec, token) = session;
    final hosts = <(String, String)>[
      ('hlth.io.mi.com', 'us'),
      for (final s in servers)
        if (s != 'cn') ('$s.hlth.io.mi.com', s),
    ];
    for (final (host, region) in hosts) {
      for (final stream in const [true, false]) {
        final label = 'Mi Fitness $host (${stream ? 'A' : 'B'})';
        Map<String, Object?>? reply;
        try {
          reply = await _healthCall(host, region, sec, token, stream: stream);
        } catch (e) {
          _note('$label: error ${_short(e)}');
          if (e is SocketException || e is TimeoutException) break; // host unreachable, skip variant B
          continue;
        }
        if (reply == null) continue; // already noted
        final code = reply['code'];
        if (code != 0) {
          _note('$label: code $code ${_short(reply['message'] ?? reply['desc'] ?? '')}');
          continue;
        }
        final found = _parseSources(_map(reply['result'])?['list']);
        _note('$label: ${found.length} dispositivos${_models(found)}');
        if (found.isNotEmpty) return found;
        break; // the call worked and the list is empty on this host
      }
    }
    return const [];
  }

  /// Signs in to the health service with the session already open, the way
  /// Mi Fitness does, without asking for the password again.
  Future<(String, String)?> _fitnessLogin() async {
    final homeToken = _cookies['serviceToken'];
    try {
      final r = await _send(
        'GET',
        Uri.parse('https://account.xiaomi.com/pass/serviceLogin?sid=miothealth&_json=true'),
        extraCookies: {'userId': ?_userId, 'cUserId': ?_cUserId, 'passToken': ?_passToken},
      );
      if (r.statusCode != 200) {
        _note('Mi Fitness: inicio de sesión HTTP ${r.statusCode}');
        return null;
      }
      final j = _json(r.body);
      final sec = j['ssecurity']?.toString();
      final location = j['location']?.toString();
      if (sec == null || sec.length < 8 || location == null || location.isEmpty) {
        _note(
          'Mi Fitness: Xiaomi no abrió la sesión (code ${j['code']}, '
          '${_passToken == null ? 'sin' : 'con'} sesión guardada)',
        );
        return null;
      }
      _cookies.remove('serviceToken');
      await _send('GET', Uri.parse(location), follow: true);
      var token = _cookies['serviceToken'];
      final nonce = j['nonce']?.toString();
      if (token == null && nonce != null) {
        final sign = base64Encode(sha1.convert(utf8.encode('nonce=$nonce&$sec')).bytes);
        final sep = location.contains('?') ? '&' : '?';
        await _send('GET', Uri.parse('$location${sep}clientSign=${Uri.encodeQueryComponent(sign)}'), follow: true);
        token = _cookies['serviceToken'];
      }
      if (token == null) {
        _note('Mi Fitness: Xiaomi no dio la sesión del servicio de salud');
        return null;
      }
      _note('Mi Fitness: sesión abierta');
      return (sec, token);
    } finally {
      if (homeToken != null) {
        _cookies['serviceToken'] = homeToken;
      } else {
        _cookies.remove('serviceToken');
      }
    }
  }

  /// Asks the health service for the bound wearables. [stream] picks how the
  /// fields are encrypted: one keystream across all fields (the way Mi
  /// Fitness sends them) or a fresh one per field (the way Mi Home does).
  Future<Map<String, Object?>?> _healthCall(
    String host,
    String region,
    String sec,
    String token, {
    required bool stream,
  }) async {
    final label = 'Mi Fitness $host (${stream ? 'A' : 'B'})';
    final nonce = makeNonce(_rng, DateTime.now());
    final signed = signedNonce(sec, nonce);
    final fields = encryptParams(
      'https://$host$_healthPath',
      'POST',
      signed,
      nonce,
      {'data': '{"page_size":50,"status":1}'},
      sec,
      signingPath: _healthPath,
      sharedStream: stream,
    )..remove('ssecurity');
    final uri = Uri.parse('https://$host$_healthPath');
    final cookies = {'cUserId': _cUserId ?? '', 'userId': _userId ?? '', 'serviceToken': token, 'locale': 'en_us'};
    final http.Response r;
    if (stream) {
      r = await _send(
        'POST',
        uri,
        form: fields,
        headers: {'region_tag': region, 'Accept-Encoding': 'identity'},
        extraCookies: cookies,
        replaceCookies: true,
      ).timeout(const Duration(seconds: 20));
    } else {
      r = await _send(
        'POST',
        uri.replace(queryParameters: fields),
        headers: {'Accept-Encoding': 'identity', 'MIOT-ENCRYPT-ALGORITHM': 'ENCRYPT-RC4', 'region_tag': region},
        extraCookies: {...cookies, 'yetAnotherServiceToken': token, 'channel': 'MI_APP_STORE'},
        replaceCookies: true,
      ).timeout(const Duration(seconds: 20));
    }
    final body = r.body.trim();
    if (r.statusCode != 200) {
      _note('$label: HTTP ${r.statusCode} ${_short(body)}');
      return null;
    }
    if (body.startsWith('{')) {
      // Errors can come back unencrypted.
      try {
        return jsonDecode(body) as Map<String, Object?>;
      } catch (_) {}
    }
    try {
      final plain = rc4(base64Decode(signed), base64Decode(body));
      return jsonDecode(utf8.decode(plain)) as Map<String, Object?>;
    } catch (_) {
      _note('$label: respuesta que no pude leer (${body.length} bytes)');
      return null;
    }
  }

  static List<CloudDevice> _parseSources(Object? list) {
    final out = <CloudDevice>[];
    for (final src in _list(list)) {
      var detailRaw = src['detail'];
      if (detailRaw is String) {
        try {
          detailRaw = jsonDecode(detailRaw);
        } catch (_) {}
      }
      final detail = _map(detailRaw) ?? const {};
      String? key;
      for (final f in _keyFields) {
        final v = (detail[f] ?? src[f])?.toString().trim().toLowerCase().replaceFirst('0x', '');
        if (v != null && RegExp(r'^[0-9a-f]{32}$').hasMatch(v)) {
          key = v;
          break;
        }
      }
      out.add(
        CloudDevice(
          did: (src['identifier'] ?? src['did'] ?? src['sid'] ?? '').toString(),
          name: (src['name'] ?? detail['name'] ?? '').toString(),
          model: (src['model'] ?? detail['model'] ?? '').toString(),
          mac: (detail['mac'] ?? src['mac'] ?? '').toString(),
          server: 'fitness',
          bleKey: key,
        ),
      );
    }
    return out;
  }

  // ---------------------------------------------------------------- Mi Home

  Future<List<CloudDevice>> _devicesOn(String server) async {
    final homes = <(Object, Object)>[];
    final h = await _api(server, '/v2/homeroom/gethome', {
      'data': '{"fg": true, "fetch_share": true, "fetch_share_dev": true, "limit": 300, "app_ver": 7}',
    });
    if (h != null && h['code'] != 0) _note('Mi Home $server: code ${h['code']} ${_short(h['message'] ?? '')}');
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
    if (r.statusCode != 200) {
      _note('Mi Home $server $path: HTTP ${r.statusCode}');
      return null;
    }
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
    bool replaceCookies = false,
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
      final cookies = replaceCookies ? extraCookies : {..._cookies, ...extraCookies};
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

  static String encSignature(String url, String method, String signedNonce, Map<String, String> params) =>
      signWithPath(url.split('com')[1].replaceFirst('/app/', '/'), method, signedNonce, params);

  /// SHA-1 over METHOD&path&k=v...&signedNonce, base64.
  static String signWithPath(String path, String method, String signedNonce, Map<String, String> params) {
    final parts = [method.toUpperCase(), path, for (final e in params.entries) '${e.key}=${e.value}', signedNonce];
    return base64Encode(sha1.convert(utf8.encode(parts.join('&'))).bytes);
  }

  /// Encrypts [params] the way Xiaomi's apps do. Mi Home signs the path
  /// without "/app" and encrypts each field with a fresh keystream; Mi
  /// Fitness signs [signingPath] as given and, with [sharedStream], runs one
  /// keystream across the fields in sorted order.
  static Map<String, String> encryptParams(
    String url,
    String method,
    String signedNonce,
    String nonce,
    Map<String, String> params,
    String ssecurity, {
    String? signingPath,
    bool sharedStream = false,
  }) {
    final path = signingPath ?? url.split('com')[1].replaceFirst('/app/', '/');
    final sorted = sharedStream ? (params.keys.toList()..sort()) : params.keys.toList();
    final p = {for (final k in sorted) k: params[k]!};
    p['rc4_hash__'] = signWithPath(path, method, signedNonce, p);
    final key = base64Decode(signedNonce);
    final keys = sharedStream ? (p.keys.toList()..sort()) : p.keys.toList();
    final cipher = sharedStream ? Rc4(key) : null;
    final enc = <String, String>{};
    for (final k in keys) {
      final data = utf8.encode(p[k]!);
      enc[k] = base64Encode(cipher != null ? cipher.crypt(data) : rc4(key, data));
    }
    enc['signature'] = signWithPath(path, method, signedNonce, enc);
    enc['ssecurity'] = ssecurity;
    enc['_nonce'] = nonce;
    return enc;
  }

  /// RC4 that drops the first [drop] bytes of keystream, as Xiaomi's API does.
  static Uint8List rc4(List<int> key, List<int> data, {int drop = 1024}) => Rc4(key, drop: drop).crypt(data);
}

/// RC4 whose keystream carries on from one [crypt] call to the next.
class Rc4 {
  Rc4(List<int> key, {int drop = 1024}) {
    var j = 0;
    for (var i = 0; i < 256; i++) {
      j = (j + _s[i] + key[i % key.length]) & 0xff;
      final t = _s[i];
      _s[i] = _s[j];
      _s[j] = t;
    }
    for (var k = 0; k < drop; k++) {
      _next();
    }
  }

  final _s = List<int>.generate(256, (i) => i);
  var _i = 0;
  var _j = 0;

  int _next() {
    _i = (_i + 1) & 0xff;
    _j = (_j + _s[_i]) & 0xff;
    final t = _s[_i];
    _s[_i] = _s[_j];
    _s[_j] = t;
    return _s[(_s[_i] + _s[_j]) & 0xff];
  }

  Uint8List crypt(List<int> data) {
    final out = Uint8List(data.length);
    for (var k = 0; k < data.length; k++) {
      out[k] = data[k] ^ _next();
    }
    return out;
  }
}
