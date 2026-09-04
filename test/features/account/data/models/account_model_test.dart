import 'package:citywide_dev/features/account/data/models/account_model.dart';
import 'package:citywide_dev/features/account/domain/entities/account_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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

  group('AccountModel', () {
    test('should be a subclass of AccountEntity', () {
      expect(tAccountModel, isA<AccountEntity>());
    });

    group('fromJson', () {
      test('should return a valid model when the JSON balance is an int (kobo)', () {
        final Map<String, dynamic> jsonMap = {
          'account_id': 'acc_123',
          'account_number': '1234567890',
          'account_name': 'Test User',
          'bank_code': '001',
          'bank_name': 'Test Bank',
          'balance_in_kobo': 10000,
          'currency': 'NGN',
          'status': 'Active',
          'tier_level': 'Tier 1',
          'is_restricted': false,
        };

        final result = AccountModel.fromJson(jsonMap);

        expect(result, tAccountModel);
      });

      test('should return a valid model when the JSON balance is a double (Naira)', () {
        final Map<String, dynamic> jsonMap = {
          'account_id': 'acc_123',
          'account_number': '1234567890',
          'account_name': 'Test User',
          'bank_code': '001',
          'bank_name': 'Test Bank',
          'balance': 100.0,
          'currency': 'NGN',
          'status': 'Active',
          'tier_level': 'Tier 1',
          'is_restricted': false,
        };

        final result = AccountModel.fromJson(jsonMap);

        expect(result.balance, 10000);
      });
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tAccountModel.toJson();

      final expectedMap = {
        'account_id': 'acc_123',
        'account_number': '1234567890',
        'account_name': 'Test User',
        'bank_code': '001',
        'bank_name': 'Test Bank',
        'balance_in_kobo': 10000,
        'currency': 'NGN',
        'tier_level': 'Tier 1',
        'status': 'Active',
        'is_restricted': false,
      };

      expect(result, expectedMap);
    });
  });
}
