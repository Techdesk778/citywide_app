import 'package:citywide_dev/features/transfers/data/models/beneficiary_model.dart';
import 'package:citywide_dev/features/transfers/domain/entities/beneficiary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tBeneficiaryModel = BeneficiaryModel(
    beneficiaryId: '1',
    fullName: 'John Doe',
    accountNumber: '1234567890',
    bankName: 'CityWide Bank',
    bankCode: '001',
  );

  group('BeneficiaryModel', () {
    test('should be a subclass of Beneficiary entity', () {
      expect(tBeneficiaryModel, isA<Beneficiary>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'beneficiaryId': '1',
        'full_name': 'John Doe',
        'account_number': '1234567890',
        'bank_name': 'CityWide Bank',
        'bank_code': '001',
        'profile_image': null,
      };

      final result = BeneficiaryModel.fromJson(jsonMap);

      expect(result, tBeneficiaryModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tBeneficiaryModel.toJson();

      final expectedMap = {
        'beneficiaryId': '1',
        'full_name': 'John Doe',
        'account_number': '1234567890',
        'bank_name': 'CityWide Bank',
        'bank_code': '001',
        'profile_image': null,
      };

      expect(result, expectedMap);
    });
  });
}
