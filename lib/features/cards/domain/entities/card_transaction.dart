import 'package:equatable/equatable.dart';

class CardTransaction extends Equatable {
  final String transactionId;
  final String cardId;
  final String merchantName;
  final double amount;
  final String currency;
  final DateTime timestamp;
  final String status;

  const CardTransaction({
    required this.transactionId,
    required this.cardId,
    required this.merchantName,
    required this.amount,
    required this.currency,
    required this.status,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
    transactionId,
    cardId,
    merchantName,
    amount,
    currency,
    status,
    timestamp,
  ];
}
