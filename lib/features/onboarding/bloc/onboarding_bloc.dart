import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/onboarding_model.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final int totalPages = OnboardingItem.items.length;

  OnboardingBloc() : super(OnboardingState.initial()) {
    on<PageChanged>(_onPageChanged);
    on<NextStepRequested>(_onNextStepRequested);
  }

  void _onPageChanged(PageChanged event, Emitter<OnboardingState> emit) {
    emit(
      state.copyWith(
        currentIndex: event.index,
        isLastPage: event.index == totalPages - 1,
      ),
    );
  }

  void _onNextStepRequested(NextStepRequested event, Emitter<OnboardingState> emit) {
    if (!state.isLastPage) {
      final nextIndex = state.currentIndex + 1;
      emit(
        state.copyWith(
          currentIndex: nextIndex,
          isLastPage: nextIndex == totalPages - 1,
        ),
      );
    }
  }
}
