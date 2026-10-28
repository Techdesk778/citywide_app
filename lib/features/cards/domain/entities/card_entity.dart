import 'package:equatable/equatable.dart';

enum CardType { virtual, credit }
enum CardBrand { visa, mastercard }
enum CardStatus { active, inactive }
enum CardCurrency { ngn, usd, eur }

abstract class CardEntity extends Equatable {
  final String cardId;
  final String cardholderName;
  final String maskedPan;
  final String expiryDate;
  final CardType cardType;
  final CardBrand brand;
  final bool isFrozen;
  final CardStatus status;

  const CardEntity({
    required this.cardId,
    required this.cardholderName,
    required this.maskedPan,
    required this.expiryDate,
    required this.cardType,
    required this.brand,
    required this.isFrozen,
    required this.status,
  });

  @override
  List<Object?> get props => [
    cardId,
    cardholderName,
    maskedPan,
    expiryDate,
    cardType,
    brand,
    isFrozen,
    status,
  ];
}
