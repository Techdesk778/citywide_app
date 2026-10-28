import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/credit_eligibility_model.dart';
import '../models/credit_score_model.dart';
import '../../domain/entities/credit_score_entity.dart';

abstract class CreditHistoryRemoteDataSource {
  Future<CreditScoreModel> getCreditScore(String userId);
  Future<CreditEligibilityModel> evaluateCreditEligibility({
    required String userId,
    required String monoAuthCode,
  });
  Future<bool> assignCreditLimitToCard({
    required String cardId,
    required double creditLimit,
  });
}

class CreditHistoryRemoteDataSourceImpl implements CreditHistoryRemoteDataSource {
  final DioClient dioClient;

  CreditHistoryRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<CreditScoreModel> getCreditScore(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return CreditScoreModel(
      score: 750,
      rating: CreditRating.excellent,
      debtToIncomeRatio: 0.18,
      activeLoans: 1,
      missedPayments: 0,
      lastUpdated: DateTime.now(),
    );
  }

  @override
  Future<CreditEligibilityModel> evaluateCreditEligibility({
    required String userId,
    required String monoAuthCode,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    const score = 750;
    if (score >= 700) {
      return CreditEligibilityModel(
        isEligible: true,
        assignedCreditLimit: 500000.0,
        rating: CreditRating.excellent,
        recommendation: 'Excellent Credit Score (750/850). Approved for ₦500,000 Credit Limit.',
        monoAccountId: 'mono_acc_$userId',
      );
    } else if (score >= 600) {
      return CreditEligibilityModel(
        isEligible: true,
        assignedCreditLimit: 250000.0,
        rating: CreditRating.good,
        recommendation: 'Good Credit Score (650/850). Approved for ₦250,000 Credit Limit.',
        monoAccountId: 'mono_acc_$userId',
      );
    } else {
      return CreditEligibilityModel(
        isEligible: false,
        assignedCreditLimit: 0.0,
        rating: CreditRating.poor,
        recommendation: 'Credit score below threshold. Please reduce active loan balances to qualify.',
        monoAccountId: 'mono_acc_$userId',
      );
    }
  }

  @override
  Future<bool> assignCreditLimitToCard({
    required String cardId,
    required double creditLimit,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }
}
