import '../../domain/entities/card_entity.dart';
import '../../domain/entities/credit_card.dart';

class CreditCardModel extends CreditCard {
  const CreditCardModel({
    required super.cardId,
    required super.cardholderName,
    required super.maskedPan,
    required super.expiryDate,
    required super.brand,
    required super.isFrozen,
    required super.status,
    required super.creditLimit,
    required super.currentBalance,
    required super.interestRate,
    required super.dueDate,
  });

  factory CreditCardModel.fromJson(Map<String, dynamic> json) {
    return CreditCardModel(
      cardId: json['cardId'] as String,
      cardholderName: json['cardholderName'] as String,
      maskedPan: json['maskedPan'] as String,
      expiryDate: json['expiryDate'] as String,
      brand: CardBrand.values.byName(
        (json['brand'] as String).toLowerCase(),
      ),
      isFrozen: json['isFrozen'] as bool? ?? false,
      status: CardStatus.values.byName(
        (json['status'] as String).toLowerCase(),
      ),
      creditLimit: (json['creditLimit'] as num).toDouble(),
      currentBalance: (json['currentBalance'] as num).toDouble(),
      interestRate: (json['interestRate'] as num).toDouble(),
      dueDate: DateTime.parse(json['dueDate'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cardId': cardId,
      'cardType': 'credit',
      'cardholderName': cardholderName,
      'maskedPan': maskedPan,
      'expiryDate': expiryDate,
      'brand': brand.name,
      'isFrozen': isFrozen,
      'status': status.name,
      'creditLimit': creditLimit,
      'currentBalance': currentBalance,
      'interestRate': interestRate,
      'dueDate': dueDate.toIso8601String(),
    };
  }
}
