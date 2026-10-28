import '../../domain/entities/escrow_transaction.dart';

class EscrowTransactionModel extends EscrowTransactionEntity {
  const EscrowTransactionModel({
    required super.id,
    required super.title,
    required super.type,
    required super.amount,
    required super.escrowFee,
    required super.currency,
    required super.recipientName,
    required super.recipientBankOrEmail,
    required super.categoryOrProduct,
    required super.deliveryDuration,
    required super.status,
    required super.createdAt,
  });

  factory EscrowTransactionModel.fromJson(Map<String, dynamic> json) {
    return EscrowTransactionModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      type: json['type'] == 'international' ? EscrowType.international : EscrowType.local,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      escrowFee: (json['escrow_fee'] as num?)?.toDouble() ?? (json['type'] == 'international' ? 2.0 : 100.0),
      currency: json['currency'] as String? ?? 'NGN',
      recipientName: json['recipient_name'] as String? ?? '',
      recipientBankOrEmail: json['recipient_bank_or_email'] as String? ?? '',
      categoryOrProduct: json['category_or_product'] as String? ?? '',
      deliveryDuration: json['delivery_duration'] as String? ?? '3 Days',
      status: _parseStatus(json['status'] as String?),
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type.name,
      'amount': amount,
      'escrow_fee': escrowFee,
      'currency': currency,
      'recipient_name': recipientName,
      'recipient_bank_or_email': recipientBankOrEmail,
      'category_or_product': categoryOrProduct,
      'delivery_duration': deliveryDuration,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static EscrowStatus _parseStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'accepted':
        return EscrowStatus.accepted;
      case 'delivered':
        return EscrowStatus.delivered;
      case 'disputed':
        return EscrowStatus.disputed;
      case 'completed':
        return EscrowStatus.completed;
      default:
        return EscrowStatus.pending;
    }
  }
}
