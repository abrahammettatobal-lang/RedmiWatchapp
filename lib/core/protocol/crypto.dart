// METTA Watch
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Ported from Gadgetbridge (XiaomiAuthService.java),
// Copyright (C) the Gadgetbridge contributors, AGPL-3.0-or-later.

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as c;
import 'package:pointycastle/export.dart';

Uint8List concat(List<List<int>> parts) {
  final b = BytesBuilder(copy: false);
  for (final p in parts) {
    b.add(p);
  }
  return b.toBytes();
}

Uint8List hmacSha256(List<int> key, List<int> input) => Uint8List.fromList(c.Hmac(c.sha256, key).convert(input).bytes);

/// Derives 64 bytes of session material (keys and nonces) from the auth key
/// and both nonces. HKDF-like expansion with the "miwear-auth" label.
Uint8List computeAuthStep3Hmac(Uint8List secretKey, Uint8List phoneNonce, Uint8List watchNonce) {
  final prk = hmacSha256(concat([phoneNonce, watchNonce]), secretKey);
  final label = ascii.encode('miwear-auth');
  final out = Uint8List(64);
  var tmp = Uint8List(0);
  var i = 0;
  var counter = 1;
  while (i < out.length) {
    tmp = hmacSha256(
      prk,
      concat([
        tmp,
        label,
        [counter & 0xff],
      ]),
    );
    for (var j = 0; j < tmp.length && i < out.length; j++, i++) {
      out[i] = tmp[j];
    }
    counter++;
  }
  return out;
}

/// AES-CCM with a 4-byte tag, as used by the V1 transports.
Uint8List aesCcmEncrypt(Uint8List key, Uint8List nonce, Uint8List plain) {
  final cipher = CCMBlockCipher(AESEngine())..init(true, AEADParameters(KeyParameter(key), 32, nonce, Uint8List(0)));
  return cipher.process(plain);
}

/// When [checkMac] is false the last 4 bytes are dropped without verifying them
/// (some watches send a bad tag).
Uint8List aesCcmDecrypt(Uint8List key, Uint8List nonce, Uint8List data, {bool checkMac = true}) {
  if (checkMac) {
    final cipher = CCMBlockCipher(AESEngine())..init(false, AEADParameters(KeyParameter(key), 32, nonce, Uint8List(0)));
    return cipher.process(data);
  }
  // Without the tag, CCM decryption is AES-CTR with counter block A1.
  final body = Uint8List.sublistView(data, 0, data.length - 4);
  return _ccmCtr(key, nonce, body, startCounter: 1);
}

Uint8List _ccmCtr(Uint8List key, Uint8List nonce, Uint8List data, {required int startCounter}) {
  // Counter block: flags (L-1) | nonce | counter (big endian, L bytes), L = 15 - nonce.length.
  final l = 15 - nonce.length;
  final iv = Uint8List(16)
    ..[0] = (l - 1) & 0x07
    ..setRange(1, 1 + nonce.length, nonce);
  var ctr = startCounter;
  for (var k = 15; k > nonce.length; k--) {
    iv[k] = ctr & 0xff;
    ctr >>= 8;
  }
  final cipher = SICStreamCipher(AESEngine())..init(true, ParametersWithIV(KeyParameter(key), iv));
  return cipher.process(data);
}

/// AES-CTR where the IV equals the key (yes, really), used by SPP V2.
Uint8List aesCtrKeyAsIv(Uint8List key, Uint8List data) {
  final cipher = SICStreamCipher(AESEngine())..init(true, ParametersWithIV(KeyParameter(key), key));
  return cipher.process(data);
}

/// CRC-16/ARC (poly 0x8005 reflected, init 0) over the payload, written the
/// same way Gadgetbridge does it.
int crc16Arc(List<int> data) {
  var crc = 0;
  for (final byte in data) {
    final b = byte & 0xff;
    for (var j = 0; j < 8; j++) {
      crc = (crc << 1) & 0xffffffff;
      if ((((crc >> 16) & 1) ^ ((b >> j) & 1)) == 1) crc ^= 0x8005;
    }
  }
  // Integer.reverse(crc) >>> 16
  var r = 0;
  for (var k = 0; k < 32; k++) {
    r = (r << 1) | ((crc >> k) & 1);
  }
  return (r >> 16) & 0xffff;
}
