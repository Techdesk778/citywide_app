import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/escrow_transaction.dart';
import '../repositories/escrow_repository.dart';

class InitiateLocalEscrowParams extends Equatable {
  final String category;
  final double amount;
  final String recipientAccountNumber;
  final String bankCode;
  final String reason;
  final String recipientContact;
  final String deliveryDuration;
  final String initiatorUserId;

  const InitiateLocalEscrowParams({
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
  List<Object?> get props => [
        category,
        amount,
        recipientAccountNumber,
        bankCode,
        reason,
        recipientContact,
        deliveryDuration,
        initiatorUserId,
      ];
}

class InitiateLocalEscrow implements UseCase<EscrowTransactionEntity, InitiateLocalEscrowParams> {
  final EscrowRepository repository;

  InitiateLocalEscrow(this.repository);

  @override
  Future<Either<Failure, EscrowTransactionEntity>> call(InitiateLocalEscrowParams params) async {
    return await repository.initiateLocalEscrow(
      category: params.category,
      amount: params.amount,
      recipientAccountNumber: params.recipientAccountNumber,
      bankCode: params.bankCode,
      reason: params.reason,
      recipientContact: params.recipientContact,
      deliveryDuration: params.deliveryDuration,
      initiatorUserId: params.initiatorUserId,
    );
  }
}
