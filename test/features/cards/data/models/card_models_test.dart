import 'package:citywide_dev/features/cards/data/models/credit_card_model.dart';
import 'package:citywide_dev/features/cards/data/models/virtual_card_model.dart';
import 'package:citywide_dev/features/cards/domain/entities/card_entity.dart';
import 'package:citywide_dev/features/cards/domain/entities/credit_card.dart';
import 'package:citywide_dev/features/cards/domain/entities/virtual_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tVirtualCardModel = VirtualCardModel(
    cardId: '1',
    cardholderName: 'John Doe',
    maskedPan: '4242',
    expiryDate: '12/25',
    brand: CardBrand.visa,
    isFrozen: false,
    status: CardStatus.active,
    spendingLimit: 1000.0,
    currentSpent: 200.0,
    currency: CardCurrency.usd,
  );

  final tDueDate = DateTime(2026, 9, 25);
  final tCreditCardModel = CreditCardModel(
    cardId: '2',
    cardholderName: 'Jane Doe',
    maskedPan: '5555',
    expiryDate: '09/27',
    brand: CardBrand.mastercard,
    isFrozen: false,
    status: CardStatus.active,
    creditLimit: 5000.0,
    currentBalance: 1500.0,
    interestRate: 15.0,
    dueDate: tDueDate,
  );

  group('VirtualCardModel', () {
    test('should be a subclass of VirtualCard entity', () {
      expect(tVirtualCardModel, isA<VirtualCard>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'cardId': '1',
        'cardholderName': 'John Doe',
        'maskedPan': '4242',
        'expiryDate': '12/25',
        'brand': 'visa',
        'isFrozen': false,
        'status': 'active',
        'spendingLimit': 1000.0,
        'currentSpent': 200.0,
        'currency': 'usd',
      };

      final result = VirtualCardModel.fromJson(jsonMap);

      expect(result, tVirtualCardModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tVirtualCardModel.toJson();

      final expectedMap = {
        'cardId': '1',
        'cardType': 'virtual',
        'cardholderName': 'John Doe',
        'maskedPan': '4242',
        'expiryDate': '12/25',
        'brand': 'visa',
        'isFrozen': false,
        'status': 'active',
        'spendingLimit': 1000.0,
        'currentSpent': 200.0,
        'currency': 'usd',
      };

      expect(result, expectedMap);
    });
  });

  group('CreditCardModel', () {
    test('should be a subclass of CreditCard entity', () {
      expect(tCreditCardModel, isA<CreditCard>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'cardId': '2',
        'cardholderName': 'Jane Doe',
        'maskedPan': '5555',
        'expiryDate': '09/27',
        'brand': 'mastercard',
        'isFrozen': false,
        'status': 'active',
        'creditLimit': 5000.0,
        'currentBalance': 1500.0,
        'interestRate': 15.0,
        'dueDate': tDueDate.toIso8601String(),
      };

      final result = CreditCardModel.fromJson(jsonMap);

      expect(result, tCreditCardModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tCreditCardModel.toJson();

      final expectedMap = {
        'cardId': '2',
        'cardType': 'credit',
        'cardholderName': 'Jane Doe',
        'maskedPan': '5555',
        'expiryDate': '09/27',
        'brand': 'mastercard',
        'isFrozen': false,
        'status': 'active',
        'creditLimit': 5000.0,
        'currentBalance': 1500.0,
        'interestRate': 15.0,
        'dueDate': tDueDate.toIso8601String(),
      };

      expect(result, expectedMap);
    });
  });
}
