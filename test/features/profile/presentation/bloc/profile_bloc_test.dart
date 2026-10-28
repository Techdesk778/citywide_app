import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/profile/domain/entities/user_profile.dart';
import 'package:citywide_dev/features/profile/domain/usecases/get_user_profile.dart';
import 'package:citywide_dev/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:citywide_dev/features/profile/presentation/bloc/profile_event.dart';
import 'package:citywide_dev/features/profile/presentation/bloc/profile_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetUserProfile extends Mock implements GetUserProfile {}

void main() {
  late ProfileBloc bloc;
  late MockGetUserProfile mockGetUserProfile;

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockGetUserProfile = MockGetUserProfile();
    bloc = ProfileBloc(getUserProfile: mockGetUserProfile);
  });

  tearDown(() {
    bloc.close();
  });

  final tProfile = UserProfile(
    userId: 'user_123',
    phoneNumber: '+2348012345678',
    address: '123 Street',
    dateOfBirth: DateTime(1990, 1, 1),
    gender: 'Male',
    occupation: 'Engineer',
  );

  test('initial state should be initial', () {
    expect(bloc.state, const ProfileState());
  });

  group('FetchProfileEvent', () {
    blocTest<ProfileBloc, ProfileState>(
      'should emit [loading, loaded] when data is gotten successfully',
      build: () {
        when(() => mockGetUserProfile(any())).thenAnswer((_) async => Right(tProfile));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchProfileEvent()),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        ProfileState(status: ProfileStatus.loaded, profile: tProfile),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [loading, error] when getting data fails',
      build: () {
        when(() => mockGetUserProfile(any())).thenAnswer((_) async => const Left(ServerFailure('failure')));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchProfileEvent()),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        const ProfileState(status: ProfileStatus.error, errorMessage: 'failure'),
      ],
    );
  });
}
