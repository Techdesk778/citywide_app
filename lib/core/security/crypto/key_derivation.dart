import 'dart:convert';
import 'package:crypto/crypto.dart';

class KeyDerivation {
  KeyDerivation._();

  static List<int> deriveKey({
    required String password,
    required String salt,
    int iterations = 1000,
    int keyLengthBytes = 32,
  }) {
    List<int> key = utf8.encode('$password:$salt');
    for (int i = 0; i < iterations; i++) {
      key = sha256.convert(key).bytes;
    }
    return key.sublist(0, keyLengthBytes);
  }
}
