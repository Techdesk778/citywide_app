import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class CacheManager {
  Future<void> writeSecure(String key, String value);
  Future<String?> readSecure(String key);
  Future<void> deleteSecure(String key);
  Future<void> clearSecure();

  Future<void> writeString(String key, String value);
  String? readString(String key);
  Future<void> writeBool(String key, bool value);
  bool? readBool(String key);
  Future<void> remove(String key);
}

class CacheManagerImpl implements CacheManager {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;

  CacheManagerImpl({
    required this.secureStorage,
    required this.sharedPreferences,
  });

  @override
  Future<void> writeSecure(String key, String value) async {
    await secureStorage.write(key: key, value: value);
  }

  @override
  Future<String?> readSecure(String key) async {
    return await secureStorage.read(key: key);
  }

  @override
  Future<void> deleteSecure(String key) async {
    await secureStorage.delete(key: key);
  }

  @override
  Future<void> clearSecure() async {
    await secureStorage.deleteAll();
  }

  @override
  Future<void> writeString(String key, String value) async {
    await sharedPreferences.setString(key, value);
  }

  @override
  String? readString(String key) {
    return sharedPreferences.getString(key);
  }

  @override
  Future<void> writeBool(String key, bool value) async {
    await sharedPreferences.setBool(key, value);
  }

  @override
  bool? readBool(String key) {
    return sharedPreferences.getBool(key);
  }

  @override
  Future<void> remove(String key) async {
    await sharedPreferences.remove(key);
  }
}
