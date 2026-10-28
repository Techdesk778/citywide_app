import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/credit_eligibility_entity.dart';
import '../../domain/entities/credit_score_entity.dart';
import '../../domain/repositories/credit_history_repository.dart';
import '../datasources/credit_history_remote_data_source.dart';

class CreditHistoryRepositoryImpl implements CreditHistoryRepository {
  final CreditHistoryRemoteDataSource remoteDataSource;

  CreditHistoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, CreditScoreEntity>> getCreditScore(String userId) async {
    try {
      final scoreModel = await remoteDataSource.getCreditScore(userId);
      return Right(scoreModel);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch credit score: $e'));
    }
  }

  @override
  Future<Either<Failure, CreditEligibilityEntity>> evaluateCreditEligibility({
    required String userId,
    required String monoAuthCode,
  }) async {
    try {
      final eligibilityModel = await remoteDataSource.evaluateCreditEligibility(
        userId: userId,
        monoAuthCode: monoAuthCode,
      );
      return Right(eligibilityModel);
    } catch (e) {
      return Left(ServerFailure('Credit eligibility check failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> assignCreditLimitToCard({
    required String cardId,
    required double creditLimit,
  }) async {
    try {
      final result = await remoteDataSource.assignCreditLimitToCard(
        cardId: cardId,
        creditLimit: creditLimit,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Failed to assign credit limit: $e'));
    }
  }
}
