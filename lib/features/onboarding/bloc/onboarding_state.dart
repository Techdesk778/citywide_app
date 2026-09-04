import 'package:equatable/equatable.dart';

class OnboardingState extends Equatable {
  final int currentIndex;
  final bool isLastPage;

  const OnboardingState({
    required this.currentIndex,
    required this.isLastPage,
  });

  factory OnboardingState.initial() {
    return const OnboardingState(
      currentIndex: 0,
      isLastPage: false,
    );
  }

  OnboardingState copyWith({
    int? currentIndex,
    bool? isLastPage,
  }) {
    return OnboardingState(
      currentIndex: currentIndex ?? this.currentIndex,
      isLastPage: isLastPage ?? this.isLastPage,
    );
  }

  @override
  List<Object?> get props => [currentIndex, isLastPage];
}
