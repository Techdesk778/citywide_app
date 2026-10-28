import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/credit_history_repository.dart';

class AssignCreditLimitParams extends Equatable {
  final String cardId;
  final double creditLimit;

  const AssignCreditLimitParams({
    required this.cardId,
    required this.creditLimit,
  });

  @override
  List<Object?> get props => [cardId, creditLimit];
}

class AssignCardCreditLimit implements UseCase<bool, AssignCreditLimitParams> {
  final CreditHistoryRepository repository;

  AssignCardCreditLimit(this.repository);

  @override
  Future<Either<Failure, bool>> call(AssignCreditLimitParams params) async {
    return await repository.assignCreditLimitToCard(
      cardId: params.cardId,
      creditLimit: params.creditLimit,
    );
  }
}
