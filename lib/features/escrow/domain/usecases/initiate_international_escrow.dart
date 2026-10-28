import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/escrow_transaction.dart';
import '../repositories/escrow_repository.dart';

class InitiateInternationalEscrowParams extends Equatable {
  final String productType;
  final int shipmentQuantity;
  final String originCountry;
  final String destinationCountry;
  final double amount;
  final String currency;
  final String logisticsMethod;
  final String recipientEmail;
  final String initiatorUserId;

  const InitiateInternationalEscrowParams({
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
  List<Object?> get props => [
        productType,
        shipmentQuantity,
        originCountry,
        destinationCountry,
        amount,
        currency,
        logisticsMethod,
        recipientEmail,
        initiatorUserId,
      ];
}

class InitiateInternationalEscrow implements UseCase<EscrowTransactionEntity, InitiateInternationalEscrowParams> {
  final EscrowRepository repository;

  InitiateInternationalEscrow(this.repository);

  @override
  Future<Either<Failure, EscrowTransactionEntity>> call(InitiateInternationalEscrowParams params) async {
    return await repository.initiateInternationalEscrow(
      productType: params.productType,
      shipmentQuantity: params.shipmentQuantity,
      originCountry: params.originCountry,
      destinationCountry: params.destinationCountry,
      amount: params.amount,
      currency: params.currency,
      logisticsMethod: params.logisticsMethod,
      recipientEmail: params.recipientEmail,
      initiatorUserId: params.initiatorUserId,
    );
  }
}
