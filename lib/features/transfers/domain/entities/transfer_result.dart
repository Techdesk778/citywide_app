import 'package:equatable/equatable.dart';

class TransferResult extends Equatable {
  final String transactionId;
  final String reference;
  final double amount;
  final String status;
  final DateTime timestamp;

  const TransferResult({
    required this.transactionId,
    required this.reference,
    required this.amount,
    required this.status,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [transactionId, reference, amount, status, timestamp];
}
