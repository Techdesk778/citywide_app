import '../../domain/entities/card_entity.dart';
import '../../domain/entities/virtual_card.dart';

class VirtualCardModel extends VirtualCard {
  const VirtualCardModel({
    required super.cardId,
    required super.cardholderName,
    required super.maskedPan,
    required super.expiryDate,
    required super.brand,
    required super.isFrozen,
    required super.status,
    required super.spendingLimit,
    required super.currentSpent,
    required super.currency,
  });

  factory VirtualCardModel.fromJson(Map<String, dynamic> json) {
    return VirtualCardModel(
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
      spendingLimit: (json['spendingLimit'] as num).toDouble(),
      currentSpent: (json['currentSpent'] as num).toDouble(),
      currency: CardCurrency.values.byName(
        (json['currency'] as String).toLowerCase(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cardId': cardId,
      'cardType': 'virtual',
      'cardholderName': cardholderName,
      'maskedPan': maskedPan,
      'expiryDate': expiryDate,
      'brand': brand.name,
      'isFrozen': isFrozen,
      'status': status.name,
      'spendingLimit': spendingLimit,
      'currentSpent': currentSpent,
      'currency': currency.name,
    };
  }
}
