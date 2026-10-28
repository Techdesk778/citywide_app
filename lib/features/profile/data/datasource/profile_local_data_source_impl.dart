import '../../../../core/cache/cache_manager.dart';
import 'profile_local_data_source.dart';

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final CacheManager cacheManager;
  static const String _biometricKey = 'biometric_enabled';

  ProfileLocalDataSourceImpl({required this.cacheManager});

  @override
  Future<void> saveBiometricPreference(bool enabled) async {
    await cacheManager.writeBool(_biometricKey, enabled);
  }

  @override
  Future<bool?> getBiometricPreference() async {
    return cacheManager.readBool(_biometricKey);
  }
}
