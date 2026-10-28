import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/escrow_transaction.dart';
import '../../domain/repositories/escrow_repository.dart';
import '../datasources/escrow_remote_data_source.dart';

class EscrowRepositoryImpl implements EscrowRepository {
  final EscrowRemoteDataSource remoteDataSource;

  EscrowRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<EscrowTransactionEntity>>> getActiveEscrows(String userId) async {
    try {
      final list = await remoteDataSource.getActiveEscrows(userId);
      return Right(list);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch active escrows: $e'));
    }
  }

  @override
  Future<Either<Failure, EscrowTransactionEntity>> initiateLocalEscrow({
    required String category,
    required double amount,
    required String recipientAccountNumber,
    required String bankCode,
    required String reason,
    required String recipientContact,
    required String deliveryDuration,
    required String initiatorUserId,
  }) async {
    try {
      final res = await remoteDataSource.initiateLocalEscrow(
        category: category,
        amount: amount,
        recipientAccountNumber: recipientAccountNumber,
        bankCode: bankCode,
        reason: reason,
        recipientContact: recipientContact,
        deliveryDuration: deliveryDuration,
        initiatorUserId: initiatorUserId,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to initiate Local Escrow: $e'));
    }
  }

  @override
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
  }) async {
    try {
      final res = await remoteDataSource.initiateInternationalEscrow(
        productType: productType,
        shipmentQuantity: shipmentQuantity,
        originCountry: originCountry,
        destinationCountry: destinationCountry,
        amount: amount,
        currency: currency,
        logisticsMethod: logisticsMethod,
        recipientEmail: recipientEmail,
        initiatorUserId: initiatorUserId,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to initiate International Escrow: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> acceptEscrow(String escrowId) async {
    try {
      final res = await remoteDataSource.acceptEscrow(escrowId);
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to accept escrow: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> confirmEscrowDelivery(String escrowId) async {
    try {
      final res = await remoteDataSource.confirmEscrowDelivery(escrowId);
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to confirm delivery: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> fileEscrowDispute(String escrowId, String reason) async {
    try {
      final res = await remoteDataSource.fileEscrowDispute(escrowId, reason);
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to file dispute: $e'));
    }
  }
}
