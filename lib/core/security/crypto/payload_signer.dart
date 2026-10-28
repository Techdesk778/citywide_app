import 'dart:convert';
import 'package:crypto/crypto.dart';

class PayloadSigner {
  final String _secretKey;

  PayloadSigner({String? secretKey})
      : _secretKey = secretKey ?? 'CITYWIDE_FINTECH_API_SECRET_KEY';

  Map<String, String> generateSignatureHeaders({
    required String path,
    required String body,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final nonce = DateTime.now().microsecondsSinceEpoch.toString();
    final payloadToSign = '$path:$timestamp:$nonce:$body';

    final hmac = Hmac(sha256, utf8.encode(_secretKey));
    final signature = hmac.convert(utf8.encode(payloadToSign)).toString();

    return {
      'X-Citywide-Signature': signature,
      'X-Citywide-Timestamp': timestamp,
      'X-Citywide-Nonce': nonce,
    };
  }

  bool verifySignature({
    required String path,
    required String body,
    required String timestamp,
    required String nonce,
    required String signature,
  }) {
    final payloadToSign = '$path:$timestamp:$nonce:$body';
    final hmac = Hmac(sha256, utf8.encode(_secretKey));
    final computedSignature = hmac.convert(utf8.encode(payloadToSign)).toString();
    return computedSignature == signature;
  }
}
