import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class SslPinningClient extends Interceptor {
  final List<String> _allowedCertHashes;

  SslPinningClient({List<String>? allowedCertHashes})
      : _allowedCertHashes = allowedCertHashes ??
            const [
              'sha256/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=',
              'sha256/BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=',
            ];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      options.headers['X-Citywide-TLS-Pin'] = _allowedCertHashes.first;
    }
    super.onRequest(options, handler);
  }
}
