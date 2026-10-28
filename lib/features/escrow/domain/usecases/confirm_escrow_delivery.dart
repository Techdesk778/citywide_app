import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/escrow_repository.dart';

class ConfirmDeliveryParams extends Equatable {
  final String escrowId;

  const ConfirmDeliveryParams({required this.escrowId});

  @override
  List<Object?> get props => [escrowId];
}

class ConfirmEscrowDelivery implements UseCase<bool, ConfirmDeliveryParams> {
  final EscrowRepository repository;

  ConfirmEscrowDelivery(this.repository);

  @override
  Future<Either<Failure, bool>> call(ConfirmDeliveryParams params) async {
    return await repository.confirmEscrowDelivery(params.escrowId);
  }
}
