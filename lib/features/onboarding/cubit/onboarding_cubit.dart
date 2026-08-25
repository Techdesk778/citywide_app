import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/onboarding_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final int totalPages = OnboardingItem.items.length;

  OnboardingCubit() : super(OnboardingState.initial());

  void pageChanged(int index) {
    emit(
      state.copyWith(
        currentIndex: index,
        isLastPage: index == totalPages - 1,
      ),
    );
  }

  void nextPressed() {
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