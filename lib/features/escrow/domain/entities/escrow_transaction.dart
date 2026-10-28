import 'package:equatable/equatable.dart';

enum EscrowType { local, international }
enum EscrowStatus { pending, accepted, delivered, disputed, completed }

class EscrowTransactionEntity extends Equatable {
  final String id;
  final String title;
  final EscrowType type;
  final double amount;
  final double escrowFee;
  final String currency;
  final String recipientName;
  final String recipientBankOrEmail;
  final String categoryOrProduct;
  final String deliveryDuration;
  final EscrowStatus status;
  final DateTime createdAt;

  const EscrowTransactionEntity({
    required this.id,
    required this.title,
    required this.type,
    required this.amount,
    required this.escrowFee,
    required this.currency,
    required this.recipientName,
    required this.recipientBankOrEmail,
    required this.categoryOrProduct,
    required this.deliveryDuration,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        type,
        amount,
        escrowFee,
        currency,
        recipientName,
        recipientBankOrEmail,
        categoryOrProduct,
        deliveryDuration,
        status,
        createdAt,
      ];
}
