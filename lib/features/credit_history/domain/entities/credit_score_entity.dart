import 'package:equatable/equatable.dart';

enum CreditRating { excellent, good, fair, poor }

class CreditScoreEntity extends Equatable {
  final int score;
  final CreditRating rating;
  final double debtToIncomeRatio;
  final int activeLoans;
  final int missedPayments;
  final DateTime lastUpdated;

  const CreditScoreEntity({
    required this.score,
    required this.rating,
    required this.debtToIncomeRatio,
    required this.activeLoans,
    required this.missedPayments,
    required this.lastUpdated,
  });

  @override
  List<Object?> get props => [
        score,
        rating,
        debtToIncomeRatio,
        activeLoans,
        missedPayments,
        lastUpdated,
      ];
}
