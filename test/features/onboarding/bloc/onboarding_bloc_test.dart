import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/features/onboarding/bloc/onboarding_bloc.dart';
import 'package:citywide_dev/features/onboarding/bloc/onboarding_event.dart';
import 'package:citywide_dev/features/onboarding/bloc/onboarding_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late OnboardingBloc onboardingBloc;

  setUp(() {
    onboardingBloc = OnboardingBloc();
  });

  tearDown(() {
    onboardingBloc.close();
  });

  test('initial state should be initial', () {
    expect(onboardingBloc.state, OnboardingState.initial());
  });

  blocTest<OnboardingBloc, OnboardingState>(
    'should emit updated index when PageChanged is added',
    build: () => onboardingBloc,
    act: (bloc) => bloc.add(const PageChanged(1)),
    expect: () => [
      const OnboardingState(currentIndex: 1, isLastPage: false),
    ],
  );
}
