import '../../domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  const TransactionModel({
    required super.transactionId,
    required super.amount,
    required super.type,
    required super.category,
    required super.description,
    required super.timestamp,
    required super.status,
    required super.recipientSourceInfo,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      transactionId: json['transaction_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: TransactionType.values.byName((json['type'] as String).toLowerCase()),
      category: json['category'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: TransactionStatus.values.byName((json['status'] as String).toLowerCase()),
      recipientSourceInfo: json['recipient_source_info'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'amount': amount,
      'type': type.name,
      'category': category,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'status': status.name,
      'recipient_source_info': recipientSourceInfo,
    };
  }
}
