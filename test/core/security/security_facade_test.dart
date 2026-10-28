import 'package:citywide_dev/core/security/crypto/aes_gcm_cipher.dart';
import 'package:citywide_dev/core/security/crypto/payload_signer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AesGcmCipher cipher;
  late PayloadSigner signer;

  setUp(() {
    cipher = AesGcmCipher();
    signer = PayloadSigner(secretKey: 'TEST_SECRET_KEY');
  });

  group('AesGcmCipher', () {
    test('should encrypt and decrypt string successfully', () {
      const plainText = '1234-5678-9012-3456';
      final encrypted = cipher.encrypt(plainText);

      expect(encrypted, isNot(equals(plainText)));

      final decrypted = cipher.decrypt(encrypted);
      expect(decrypted, equals(plainText));
    });

    test('should return null if ciphertext is tampered', () {
      final tampered = 'invalid_cipher_data';
      final decrypted = cipher.decrypt(tampered);
      expect(decrypted, isNull);
    });
  });

  group('PayloadSigner', () {
    test('should generate and verify valid HMAC signatures', () {
      const path = '/api/v1/transfer';
      const body = '{"amount":50000}';

      final headers = signer.generateSignatureHeaders(path: path, body: body);

      expect(headers, contains('X-Citywide-Signature'));
      expect(headers, contains('X-Citywide-Timestamp'));
      expect(headers, contains('X-Citywide-Nonce'));

      final bool isValid = signer.verifySignature(
        path: path,
        body: body,
        timestamp: headers['X-Citywide-Timestamp']!,
        nonce: headers['X-Citywide-Nonce']!,
        signature: headers['X-Citywide-Signature']!,
      );

      expect(isValid, isTrue);
    });
  });
}
