import 'package:citywide_dev/core/security/biometrics/biometric_auth_service.dart';
import 'package:citywide_dev/core/security/storage/secure_storage_vault.dart';
import 'package:citywide_dev/core/security/storage/vault_keys.dart';

class BiometricKeyManager {
  final BiometricAuthService _authService;
  final SecureStorageVault _vault;

  BiometricKeyManager({
    required BiometricAuthService authService,
    required SecureStorageVault vault,
  })  : _authService = authService,
        _vault = vault;

  Future<String?> getProtectedToken({required String reason}) async {
    final bool authenticated = await _authService.authenticate(reason: reason);
    if (!authenticated) return null;
    return await _vault.read(VaultKeys.biometricKey);
  }

  Future<bool> storeProtectedToken(String token) async {
    try {
      await _vault.write(VaultKeys.biometricKey, token);
      return true;
    } catch (_) {
      return false;
    }
  }
}
