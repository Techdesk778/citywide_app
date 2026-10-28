import '../../domain/entities/transfer_result.dart';

class TransferResultModel extends TransferResult {
  const TransferResultModel({
    required super.transactionId,
    required super.reference,
    required super.amount,
    required super.status,
    required super.timestamp,
  });

  factory TransferResultModel.fromJson(Map<String, dynamic> json) {
    return TransferResultModel(
      transactionId: json['transaction_id'] as String,
      reference: json['reference'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'reference': reference,
      'amount': amount,
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
