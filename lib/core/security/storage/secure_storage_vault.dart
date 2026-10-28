import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SecureStorageVault {
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> delete(String key);
  Future<void> clearAll();
  Future<bool> containsKey(String key);
}

class SecureStorageVaultImpl implements SecureStorageVault {
  final FlutterSecureStorage _secureStorage;

  SecureStorageVaultImpl({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ??
            const FlutterSecureStorage(
              webOptions: WebOptions(dbName: 'citywide_vault', publicKey: 'citywide_vault_key'),
            );

  @override
  Future<void> write(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
    } catch (_) {
      try {
        await _secureStorage.delete(key: key);
        await _secureStorage.write(key: key, value: value);
      } catch (_) {}
    }
  }

  @override
  Future<String?> read(String key) async {
    try {
      return await _secureStorage.read(key: key);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _secureStorage.delete(key: key);
    } catch (_) {}
  }

  @override
  Future<void> clearAll() async {
    try {
      await _secureStorage.deleteAll();
    } catch (_) {}
  }

  @override
  Future<bool> containsKey(String key) async {
    try {
      return await _secureStorage.containsKey(key: key);
    } catch (_) {
      return false;
    }
  }
}
