import 'dart:convert';
import 'package:citywide_dev/core/cache/cache_manager.dart';
import '../models/kyc_status_model.dart';

abstract class KYCLocalDataSource {
  Future<void> cacheKYCStatus(KYCStatusModel status);
  Future<KYCStatusModel?> getCachedKYCStatus();
  Future<void> clearKYCCache();
}

class KYCLocalDataSourceImpl implements KYCLocalDataSource {
  final CacheManager cacheManager;
  static const String _kycStatusKey = 'CACHED_KYC_STATUS';

  KYCLocalDataSourceImpl({required this.cacheManager});

  @override
  Future<void> cacheKYCStatus(KYCStatusModel status) async {
    final jsonStr = jsonEncode(status.toJson());
    await cacheManager.writeString(_kycStatusKey, jsonStr);
  }

  @override
  Future<KYCStatusModel?> getCachedKYCStatus() async {
    final jsonStr = cacheManager.readString(_kycStatusKey);
    if (jsonStr != null) {
      try {
        final Map<String, dynamic> jsonMap = jsonDecode(jsonStr);
        return KYCStatusModel.fromJson(jsonMap);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<void> clearKYCCache() async {
    await cacheManager.remove(_kycStatusKey);
  }
}
