import 'package:equatable/equatable.dart';
import '../../domain/entities/credit_eligibility_entity.dart';
import '../../domain/entities/credit_score_entity.dart';

enum CreditHistoryStatus { initial, loading, loaded, failure }

class CreditHistoryState extends Equatable {
  final CreditHistoryStatus status;
  final CreditScoreEntity? creditScore;
  final CreditEligibilityEntity? eligibility;
  final String? errorMessage;
  final String? successMessage;

  const CreditHistoryState({
    this.status = CreditHistoryStatus.initial,
    this.creditScore,
    this.eligibility,
    this.errorMessage,
    this.successMessage,
  });

  CreditHistoryState copyWith({
    CreditHistoryStatus? status,
    CreditScoreEntity? creditScore,
    CreditEligibilityEntity? eligibility,
    String? errorMessage,
    String? successMessage,
  }) {
    return CreditHistoryState(
      status: status ?? this.status,
      creditScore: creditScore ?? this.creditScore,
      eligibility: eligibility ?? this.eligibility,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        creditScore,
        eligibility,
        errorMessage,
        successMessage,
      ];
}
