import '../models/escrow_transaction_model.dart';

abstract class EscrowRemoteDataSource {
  Future<List<EscrowTransactionModel>> getActiveEscrows(String userId);
  Future<EscrowTransactionModel> initiateLocalEscrow({
    required String category,
    required double amount,
    required String recipientAccountNumber,
    required String bankCode,
    required String reason,
    required String recipientContact,
    required String deliveryDuration,
    required String initiatorUserId,
  });
  Future<EscrowTransactionModel> initiateInternationalEscrow({
    required String productType,
    required int shipmentQuantity,
    required String originCountry,
    required String destinationCountry,
    required double amount,
    required String currency,
    required String logisticsMethod,
    required String recipientEmail,
    required String initiatorUserId,
  });
  Future<bool> acceptEscrow(String escrowId);
  Future<bool> confirmEscrowDelivery(String escrowId);
  Future<bool> fileEscrowDispute(String escrowId, String reason);
}
