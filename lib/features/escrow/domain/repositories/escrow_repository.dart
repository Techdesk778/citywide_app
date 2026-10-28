import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/escrow_transaction.dart';

abstract class EscrowRepository {
  Future<Either<Failure, List<EscrowTransactionEntity>>> getActiveEscrows(String userId);
  Future<Either<Failure, EscrowTransactionEntity>> initiateLocalEscrow({
    required String category,
    required double amount,
    required String recipientAccountNumber,
    required String bankCode,
    required String reason,
    required String recipientContact,
    required String deliveryDuration,
    required String initiatorUserId,
  });
  Future<Either<Failure, EscrowTransactionEntity>> initiateInternationalEscrow({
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
  Future<Either<Failure, bool>> acceptEscrow(String escrowId);
  Future<Either<Failure, bool>> confirmEscrowDelivery(String escrowId);
  Future<Either<Failure, bool>> fileEscrowDispute(String escrowId, String reason);
}
