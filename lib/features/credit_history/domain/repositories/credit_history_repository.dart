import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/credit_eligibility_entity.dart';
import '../entities/credit_score_entity.dart';

abstract class CreditHistoryRepository {
  Future<Either<Failure, CreditScoreEntity>> getCreditScore(String userId);
  Future<Either<Failure, CreditEligibilityEntity>> evaluateCreditEligibility({
    required String userId,
    required String monoAuthCode,
  });
  Future<Either<Failure, bool>> assignCreditLimitToCard({
    required String cardId,
    required double creditLimit,
  });
}
