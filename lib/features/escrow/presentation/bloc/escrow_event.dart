import 'package:equatable/equatable.dart';

abstract class EscrowEvent extends Equatable {
  const EscrowEvent();

  @override
  List<Object?> get props => [];
}

class FetchActiveEscrowsEvent extends EscrowEvent {
  final String userId;

  const FetchActiveEscrowsEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}

class InitiateLocalEscrowEvent extends EscrowEvent {
  final String category;
  final double amount;
  final String recipientAccountNumber;
  final String bankCode;
  final String reason;
  final String recipientContact;
  final String deliveryDuration;
  final String initiatorUserId;

  const InitiateLocalEscrowEvent({
    required this.category,
    required this.amount,
    required this.recipientAccountNumber,
    required this.bankCode,
    required this.reason,
    required this.recipientContact,
    required this.deliveryDuration,
    required this.initiatorUserId,
  });

  @override
  List<Object?> get props => [category, amount, recipientAccountNumber, bankCode, reason, recipientContact, deliveryDuration, initiatorUserId];
}

class InitiateInternationalEscrowEvent extends EscrowEvent {
  final String productType;
  final int shipmentQuantity;
  final String originCountry;
  final String destinationCountry;
  final double amount;
  final String currency;
  final String logisticsMethod;
  final String recipientEmail;
  final String initiatorUserId;

  const InitiateInternationalEscrowEvent({
    required this.productType,
    required this.shipmentQuantity,
    required this.originCountry,
    required this.destinationCountry,
    required this.amount,
    required this.currency,
    required this.logisticsMethod,
    required this.recipientEmail,
    required this.initiatorUserId,
  });

  @override
  List<Object?> get props => [productType, shipmentQuantity, originCountry, destinationCountry, amount, currency, logisticsMethod, recipientEmail, initiatorUserId];
}

class ConfirmDeliveryEvent extends EscrowEvent {
  final String escrowId;

  const ConfirmDeliveryEvent(this.escrowId);

  @override
  List<Object?> get props => [escrowId];
}

class FileDisputeEvent extends EscrowEvent {
  final String escrowId;
  final String reason;

  const FileDisputeEvent({required this.escrowId, required this.reason});

  @override
  List<Object?> get props => [escrowId, reason];
}
