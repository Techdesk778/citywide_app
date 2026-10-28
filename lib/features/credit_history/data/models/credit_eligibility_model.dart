import '../../domain/entities/credit_eligibility_entity.dart';
import '../../domain/entities/credit_score_entity.dart';

class CreditEligibilityModel extends CreditEligibilityEntity {
  const CreditEligibilityModel({
    required super.isEligible,
    required super.assignedCreditLimit,
    required super.rating,
    required super.recommendation,
    required super.monoAccountId,
  });

  factory CreditEligibilityModel.fromJson(Map<String, dynamic> json) {
    return CreditEligibilityModel(
      isEligible: json['is_eligible'] as bool? ?? true,
      assignedCreditLimit: (json['assigned_credit_limit'] as num?)?.toDouble() ?? 500000.0,
      rating: _parseRating(json['rating'] as String?),
      recommendation: json['recommendation'] as String? ?? 'Approved for City Wide Credit Card Limit',
      monoAccountId: json['mono_account_id'] as String? ?? 'mono_acc_12345',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_eligible': isEligible,
      'assigned_credit_limit': assignedCreditLimit,
      'rating': rating.name,
      'recommendation': recommendation,
      'mono_account_id': monoAccountId,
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
