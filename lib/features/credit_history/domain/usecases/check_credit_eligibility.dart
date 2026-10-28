import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/credit_eligibility_entity.dart';
import '../repositories/credit_history_repository.dart';

class CheckCreditEligibilityParams extends Equatable {
  final String userId;
  final String monoAuthCode;

  const CheckCreditEligibilityParams({
    required this.userId,
    required this.monoAuthCode,
  });

  @override
  List<Object?> get props => [userId, monoAuthCode];
}

class CheckCreditEligibility implements UseCase<CreditEligibilityEntity, CheckCreditEligibilityParams> {
  final CreditHistoryRepository repository;

  CheckCreditEligibility(this.repository);

  @override
  Future<Either<Failure, CreditEligibilityEntity>> call(CheckCreditEligibilityParams params) async {
    return await repository.evaluateCreditEligibility(
      userId: params.userId,
      monoAuthCode: params.monoAuthCode,
    );
  }
}
