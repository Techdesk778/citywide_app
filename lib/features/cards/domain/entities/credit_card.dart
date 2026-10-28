import 'card_entity.dart';

class CreditCard extends CardEntity {
  final double creditLimit;
  final double currentBalance;
  final double interestRate;
  final DateTime dueDate;

  const CreditCard({
    required super.cardId,
    required super.cardholderName,
    required super.maskedPan,
    required super.expiryDate,
    required super.brand,
    required super.isFrozen,
    required super.status,
    required this.creditLimit,
    required this.currentBalance,
    required this.interestRate,
    required this.dueDate,
  }) : super(cardType: CardType.credit);

  double get availableCredit => creditLimit - currentBalance;

  @override
  List<Object?> get props => [
    ...super.props,
    creditLimit,
    currentBalance,
    interestRate,
    dueDate,
  ];
}
