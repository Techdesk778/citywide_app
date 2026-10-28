import 'package:citywide_dev/core/cache/cache_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}
class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late CacheManagerImpl cacheManager;
  late MockFlutterSecureStorage mockSecureStorage;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSecureStorage = MockFlutterSecureStorage();
    mockSharedPreferences = MockSharedPreferences();
    cacheManager = CacheManagerImpl(
      secureStorage: mockSecureStorage,
      sharedPreferences: mockSharedPreferences,
    );
  });

  group('CacheManager - Secure Storage', () {
    test('should call write on SecureStorage', () async {
      when(() => mockSecureStorage.write(key: any(named: 'key'), value: any(named: 'value')))
          .thenAnswer((_) async => {});

      await cacheManager.writeSecure('test_key', 'test_value');

      verify(() => mockSecureStorage.write(key: 'test_key', value: 'test_value')).called(1);
    });

    test('should call read on SecureStorage', () async {
      when(() => mockSecureStorage.read(key: any(named: 'key')))
          .thenAnswer((_) async => 'test_value');

      final result = await cacheManager.readSecure('test_key');

      expect(result, 'test_value');
      verify(() => mockSecureStorage.read(key: 'test_key')).called(1);
    });
  });

  group('CacheManager - Shared Preferences', () {
    test('should call setString on SharedPreferences', () async {
      when(() => mockSharedPreferences.setString(any(), any()))
          .thenAnswer((_) async => true);

      await cacheManager.writeString('test_key', 'test_value');

      verify(() => mockSharedPreferences.setString('test_key', 'test_value')).called(1);
    });

    test('should call getString on SharedPreferences', () {
      when(() => mockSharedPreferences.getString(any()))
          .thenReturn('test_value');

      final result = cacheManager.readString('test_key');

      expect(result, 'test_value');
      verify(() => mockSharedPreferences.getString('test_key')).called(1);
    });
  });
}
