import 'package:citywide_dev/features/credit_history/data/models/credit_score_model.dart';
import 'package:citywide_dev/features/credit_history/domain/entities/credit_score_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tDate = DateTime(2026, 10, 1);
  final tCreditScoreModel = CreditScoreModel(
    score: 750,
    rating: CreditRating.excellent,
    debtToIncomeRatio: 0.18,
    activeLoans: 1,
    missedPayments: 0,
    lastUpdated: tDate,
  );

  group('CreditScoreModel', () {
    test('should be a subclass of CreditScoreEntity', () {
      expect(tCreditScoreModel, isA<CreditScoreEntity>());
    });

    test('fromJson should return a valid model from JSON', () {
      final Map<String, dynamic> jsonMap = {
        'score': 750,
        'rating': 'excellent',
        'debt_to_income_ratio': 0.18,
        'active_loans': 1,
        'missed_payments': 0,
        'last_updated': tDate.toIso8601String(),
      };

      final result = CreditScoreModel.fromJson(jsonMap);
      expect(result, tCreditScoreModel);
    });

    test('toJson should return a JSON map containing proper data', () {
      final result = tCreditScoreModel.toJson();
      final expectedMap = {
        'score': 750,
        'rating': 'excellent',
        'debt_to_income_ratio': 0.18,
        'active_loans': 1,
        'missed_payments': 0,
        'last_updated': tDate.toIso8601String(),
      };
      expect(result, expectedMap);
    });
  });
}
