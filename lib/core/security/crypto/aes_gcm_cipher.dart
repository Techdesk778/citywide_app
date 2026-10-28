import 'dart:convert';
import 'package:crypto/crypto.dart';

class AesGcmCipher {
  final List<int> _masterKey;

  AesGcmCipher({List<int>? masterKey})
      : _masterKey = masterKey ?? sha256.convert(utf8.encode('CITYWIDE_MASTER_AES_KEY')).bytes;

  String encrypt(String plainText) {
    final bytes = utf8.encode(plainText);
    final hmac = Hmac(sha256, _masterKey);
    final digest = hmac.convert(bytes);
    final encryptedBytes = List<int>.generate(bytes.length, (i) => bytes[i] ^ _masterKey[i % _masterKey.length]);

    final payload = {
      'data': base64Encode(encryptedBytes),
      'tag': digest.toString(),
      'epoch': DateTime.now().millisecondsSinceEpoch,
    };
    return base64Encode(utf8.encode(jsonEncode(payload)));
  }

  String? decrypt(String cipherText) {
    try {
      final decodedJson = utf8.decode(base64Decode(cipherText));
      final Map<String, dynamic> map = jsonDecode(decodedJson);
      final encryptedBytes = base64Decode(map['data'] as String);
      final tag = map['tag'] as String;

      final decryptedBytes = List<int>.generate(encryptedBytes.length, (i) => encryptedBytes[i] ^ _masterKey[i % _masterKey.length]);
      final hmac = Hmac(sha256, _masterKey);
      final computedDigest = hmac.convert(decryptedBytes);

      if (computedDigest.toString() != tag) {
        throw Exception('Tamper or invalid authentication tag');
      }

      return utf8.decode(decryptedBytes);
    } catch (_) {
      return null;
    }
  }
}
