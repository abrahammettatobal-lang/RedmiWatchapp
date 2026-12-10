// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiAuthService.java), AGPL-3.0-or-later.

import 'dart:typed_data';

import 'crypto.dart';

/// Keys and nonces negotiated during the encrypted handshake.
class SessionKeys {
  SessionKeys._(this.decryptionKey, this.encryptionKey, this.decryptionNonce, this.encryptionNonce);

  final Uint8List decryptionKey;
  final Uint8List encryptionKey;
  final Uint8List decryptionNonce; // 4 bytes
  final Uint8List encryptionNonce; // 4 bytes

  factory SessionKeys.derive(Uint8List secretKey, Uint8List phoneNonce, Uint8List watchNonce) {
    final m = computeAuthStep3Hmac(secretKey, phoneNonce, watchNonce);
    return SessionKeys._(
      Uint8List.fromList(m.sublist(0, 16)),
      Uint8List.fromList(m.sublist(16, 32)),
      Uint8List.fromList(m.sublist(32, 36)),
      Uint8List.fromList(m.sublist(36, 40)),
    );
  }

  bool checkDecryptionMac = true;

  Uint8List _nonce(Uint8List base, int counter) {
    final b = ByteData(12);
    for (var i = 0; i < 4; i++) {
      b.setUint8(i, base[i]);
    }
    b.setUint32(4, 0, Endian.little);
    b.setUint32(8, counter, Endian.little);
    return b.buffer.asUint8List();
  }

  /// V1 encryption: AES-CCM with nonce = encNonce | 0 | counter.
  Uint8List encrypt(Uint8List plain, int counter) =>
      aesCcmEncrypt(encryptionKey, _nonce(encryptionNonce, counter), plain);

  /// V1 decryption (the watch always uses counter 0 here).
  Uint8List decrypt(Uint8List data) =>
      aesCcmDecrypt(decryptionKey, _nonce(decryptionNonce, 0), data, checkMac: checkDecryptionMac);

  /// SPP V2 encryption.
  Uint8List encryptV2(Uint8List plain) => aesCtrKeyAsIv(encryptionKey, plain);
  Uint8List decryptV2(Uint8List data) => aesCtrKeyAsIv(decryptionKey, data);

  /// HMAC the watch must send to prove it knows the key.
  Uint8List expectedWatchHmac(Uint8List phoneNonce, Uint8List watchNonce) =>
      hmacSha256(decryptionKey, concat([watchNonce, phoneNonce]));

  /// HMAC the app sends back.
  Uint8List appConfirmHmac(Uint8List phoneNonce, Uint8List watchNonce) =>
      hmacSha256(encryptionKey, concat([phoneNonce, watchNonce]));
}
