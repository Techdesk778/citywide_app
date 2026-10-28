import 'package:equatable/equatable.dart';

enum TransactionType { credit, debit }
enum TransactionStatus { success, failed, pending }

class Transaction extends Equatable {
  final String transactionId;
  final double amount;
  final TransactionType type;
  final String category;
  final String description;
  final DateTime timestamp;
  final TransactionStatus status;
  final String recipientSourceInfo;

  const Transaction({
    required this.transactionId,
    required this.amount,
    required this.type,
    required this.category,
    required this.description,
    required this.timestamp,
    required this.status,
    required this.recipientSourceInfo,
  });

  @override
  List<Object?> get props => [
        transactionId,
        amount,
        type,
        category,
        description,
        timestamp,
        status,
        recipientSourceInfo,
      ];
}
