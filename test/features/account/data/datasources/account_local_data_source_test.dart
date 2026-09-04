import 'package:citywide_dev/features/account/data/datasources/account_local_data_source.dart';
import 'package:citywide_dev/features/account/data/models/account_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AccountLocalDataSourceImpl dataSource;

  setUp(() {
    dataSource = AccountLocalDataSourceImpl();
  });

  const tAccountModel = AccountModel(
    accountId: 'acc_123',
    accountNumber: '1234567890',
    accountName: 'Test User',
    bankCode: '001',
    bankName: 'Test Bank',
    balance: 10000,
    currency: 'NGN',
    status: 'Active',
    tierLevel: 'Tier 1',
    isRestricted: false,
  );

  group('getCachedAccount', () {
    test('should return null when there is no cached account', () async {
      final result = await dataSource.getCachedAccount();
      expect(result, null);
    });

    test('should return AccountModel when there is a cached account', () async {
      await dataSource.cacheAccount(tAccountModel);
      final result = await dataSource.getCachedAccount();
      expect(result, tAccountModel);
    });
  });

  group('clearCache', () {
    test('should clear the cached account', () async {
      await dataSource.cacheAccount(tAccountModel);
      await dataSource.clearCache();
      final result = await dataSource.getCachedAccount();
      expect(result, null);
    });
  });
}
