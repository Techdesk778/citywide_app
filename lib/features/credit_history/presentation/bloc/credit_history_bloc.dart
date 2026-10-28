import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/assign_card_credit_limit.dart';
import '../../domain/usecases/check_credit_eligibility.dart';
import '../../domain/repositories/credit_history_repository.dart';
import 'credit_history_event.dart';
import 'credit_history_state.dart';

class CreditHistoryBloc extends Bloc<CreditHistoryEvent, CreditHistoryState> {
  final CreditHistoryRepository repository;
  final CheckCreditEligibility checkCreditEligibility;
  final AssignCardCreditLimit assignCardCreditLimit;

  CreditHistoryBloc({
    required this.repository,
    required this.checkCreditEligibility,
    required this.assignCardCreditLimit,
  }) : super(const CreditHistoryState()) {
    on<FetchCreditScoreEvent>(_onFetchCreditScore);
    on<EvaluateCreditEligibilityEvent>(_onEvaluateCreditEligibility);
    on<AssignCreditLimitEvent>(_onAssignCreditLimit);
  }

  Future<void> _onFetchCreditScore(FetchCreditScoreEvent event, Emitter<CreditHistoryState> emit) async {
    emit(state.copyWith(status: CreditHistoryStatus.loading));
    final result = await repository.getCreditScore(event.userId);
    result.fold(
      (failure) => emit(state.copyWith(
        status: CreditHistoryStatus.failure,
        errorMessage: failure.message,
      )),
      (score) => emit(state.copyWith(
        status: CreditHistoryStatus.loaded,
        creditScore: score,
      )),
    );
  }

  Future<void> _onEvaluateCreditEligibility(EvaluateCreditEligibilityEvent event, Emitter<CreditHistoryState> emit) async {
    emit(state.copyWith(status: CreditHistoryStatus.loading));
    final result = await checkCreditEligibility(CheckCreditEligibilityParams(
      userId: event.userId,
      monoAuthCode: event.monoAuthCode,
    ));
    result.fold(
      (failure) => emit(state.copyWith(
        status: CreditHistoryStatus.failure,
        errorMessage: failure.message,
      )),
      (eligibility) => emit(state.copyWith(
        status: CreditHistoryStatus.loaded,
        eligibility: eligibility,
        successMessage: 'Credit evaluation completed! Limit assigned.',
      )),
    );
  }

  Future<void> _onAssignCreditLimit(AssignCreditLimitEvent event, Emitter<CreditHistoryState> emit) async {
    emit(state.copyWith(status: CreditHistoryStatus.loading));
    final result = await assignCardCreditLimit(AssignCreditLimitParams(
      cardId: event.cardId,
      creditLimit: event.creditLimit,
    ));
    result.fold(
      (failure) => emit(state.copyWith(
        status: CreditHistoryStatus.failure,
        errorMessage: failure.message,
      )),
      (_) => emit(state.copyWith(
        status: CreditHistoryStatus.loaded,
        successMessage: 'Credit limit of ₦${event.creditLimit.toStringAsFixed(0)} successfully bound to card!',
      )),
    );
  }
}
