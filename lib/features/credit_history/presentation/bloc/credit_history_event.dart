import 'package:equatable/equatable.dart';

abstract class CreditHistoryEvent extends Equatable {
  const CreditHistoryEvent();

  @override
  List<Object?> get props => [];
}

class FetchCreditScoreEvent extends CreditHistoryEvent {
  final String userId;

  const FetchCreditScoreEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}

class EvaluateCreditEligibilityEvent extends CreditHistoryEvent {
  final String userId;
  final String monoAuthCode;

  const EvaluateCreditEligibilityEvent({
    required this.userId,
    required this.monoAuthCode,
  });

  @override
  List<Object?> get props => [userId, monoAuthCode];
}

class AssignCreditLimitEvent extends CreditHistoryEvent {
  final String cardId;
  final double creditLimit;

  const AssignCreditLimitEvent({
    required this.cardId,
    required this.creditLimit,
  });

  @override
  List<Object?> get props => [cardId, creditLimit];
}
