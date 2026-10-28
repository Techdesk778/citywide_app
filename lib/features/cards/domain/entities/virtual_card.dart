import 'card_entity.dart';

class VirtualCard extends CardEntity {
  final double spendingLimit;
  final double currentSpent;
  final CardCurrency currency;

  const VirtualCard({
    required super.cardId,
    required super.cardholderName,
    required super.maskedPan,
    required super.expiryDate,
    required super.brand,
    required super.isFrozen,
    required super.status,
    required this.spendingLimit,
    required this.currentSpent,
    required this.currency,
  }) : super(cardType: CardType.virtual);

  @override
  List<Object?> get props => [
    ...super.props,
    spendingLimit,
    currentSpent,
    currency,
  ];
}
