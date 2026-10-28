import 'package:citywide_dev/features/kyc_verification/data/models/kyc_status_model.dart';
import 'package:citywide_dev/features/kyc_verification/domain/entities/kyc_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tKYCStatusModel = KYCStatusModel(
    tier: KYCTier.tier1,
    isBvnVerified: true,
    isNinVerified: false,
    isLivenessVerified: false,
    isIdVerified: false,
    isAddressVerified: false,
    dailyLimit: 300000.0,
    singleTransactionLimit: 100000.0,
  );

  group('KYCStatusModel', () {
    test('should be a subclass of KYCStatusEntity', () {
      expect(tKYCStatusModel, isA<KYCStatusEntity>());
    });

    test('fromJson should return a valid model from JSON', () {
      final Map<String, dynamic> jsonMap = {
        'tier': 'tier1',
        'is_bvn_verified': true,
        'is_nin_verified': false,
        'is_liveness_verified': false,
        'is_id_verified': false,
        'is_address_verified': false,
        'daily_limit': 300000.0,
        'single_transaction_limit': 100000.0,
      };

      final result = KYCStatusModel.fromJson(jsonMap);
      expect(result, tKYCStatusModel);
    });

    test('toJson should return a JSON map containing proper data', () {
      final result = tKYCStatusModel.toJson();
      final expectedMap = {
        'tier': 'tier1',
        'is_bvn_verified': true,
        'is_nin_verified': false,
        'is_liveness_verified': false,
        'is_id_verified': false,
        'is_address_verified': false,
        'daily_limit': 300000.0,
        'single_transaction_limit': 100000.0,
        'rejection_reason': null,
      };
      expect(result, expectedMap);
    });
  });
}
