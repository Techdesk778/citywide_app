import '../../domain/entities/credit_score_entity.dart';

class CreditScoreModel extends CreditScoreEntity {
  const CreditScoreModel({
    required super.score,
    required super.rating,
    required super.debtToIncomeRatio,
    required super.activeLoans,
    required super.missedPayments,
    required super.lastUpdated,
  });

  factory CreditScoreModel.fromJson(Map<String, dynamic> json) {
    return CreditScoreModel(
      score: json['score'] as int? ?? 720,
      rating: _parseRating(json['rating'] as String?),
      debtToIncomeRatio: (json['debt_to_income_ratio'] as num?)?.toDouble() ?? 0.25,
      activeLoans: json['active_loans'] as int? ?? 1,
      missedPayments: json['missed_payments'] as int? ?? 0,
      lastUpdated: json['last_updated'] != null
          ? DateTime.parse(json['last_updated'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'rating': rating.name,
      'debt_to_income_ratio': debtToIncomeRatio,
      'active_loans': activeLoans,
      'missed_payments': missedPayments,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }

  static CreditRating _parseRating(String? ratingStr) {
    switch (ratingStr?.toLowerCase()) {
      case 'excellent':
        return CreditRating.excellent;
      case 'good':
        return CreditRating.good;
      case 'fair':
        return CreditRating.fair;
      default:
        return CreditRating.poor;
    }
  }
}
