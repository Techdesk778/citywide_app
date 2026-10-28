import 'package:equatable/equatable.dart';
import 'credit_score_entity.dart';

class CreditEligibilityEntity extends Equatable {
  final bool isEligible;
  final double assignedCreditLimit;
  final CreditRating rating;
  final String recommendation;
  final String monoAccountId;

  const CreditEligibilityEntity({
    required this.isEligible,
    required this.assignedCreditLimit,
    required this.rating,
    required this.recommendation,
    required this.monoAccountId,
  });

  @override
  List<Object?> get props => [
        isEligible,
        assignedCreditLimit,
        rating,
        recommendation,
        monoAccountId,
      ];
}
