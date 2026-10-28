import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';
import 'package:citywide_dev/features/auth/domain/usecases/get_auth_state_changes_usecase.dart';
import 'package:citywide_dev/features/auth/domain/usecases/login_usecase.dart';
import 'package:citywide_dev/features/auth/domain/usecases/logout_usecase.dart';
import 'package:citywide_dev/features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:citywide_dev/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:citywide_dev/features/auth/domain/usecases/update_profile_usecase.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_event.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}
class MockSignUpUseCase extends Mock implements SignUpUseCase {}
class MockLogoutUseCase extends Mock implements LogoutUseCase {}
class MockSendPasswordResetEmailUseCase extends Mock implements SendPasswordResetEmailUseCase {}
class MockGetAuthStateChangesUseCase extends Mock implements GetAuthStateChangesUseCase {}
class MockUpdateProfileUseCase extends Mock implements UpdateProfileUseCase {}

void main() {
  late AuthBloc authBloc;
  late MockLoginUseCase mockLoginUseCase;
  late MockSignUpUseCase mockSignUpUseCase;
  late MockLogoutUseCase mockLogoutUseCase;
  late MockSendPasswordResetEmailUseCase mockSendPasswordResetEmailUseCase;
  late MockGetAuthStateChangesUseCase mockGetAuthStateChangesUseCase;
  late MockUpdateProfileUseCase mockUpdateProfileUseCase;

  late StreamController<UserEntity?> authStateController;

  setUpAll(() {
    registerFallbackValue(const LoginParams(email: '', password: ''));
    registerFallbackValue(const SignUpParams(surname: '', firstName: '', email: '', password: ''));
    registerFallbackValue(UpdateProfileParams(displayName: '', photoUrl: ''));
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockSignUpUseCase = MockSignUpUseCase();
    mockLogoutUseCase = MockLogoutUseCase();
    mockSendPasswordResetEmailUseCase = MockSendPasswordResetEmailUseCase();
    mockGetAuthStateChangesUseCase = MockGetAuthStateChangesUseCase();
    mockUpdateProfileUseCase = MockUpdateProfileUseCase();

    authStateController = StreamController<UserEntity?>();
    when(() => mockGetAuthStateChangesUseCase()).thenAnswer((_) => authStateController.stream);

    authBloc = AuthBloc(
      loginUseCase: mockLoginUseCase,
      signUpUseCase: mockSignUpUseCase,
      logoutUseCase: mockLogoutUseCase,
      sendPasswordResetEmailUseCase: mockSendPasswordResetEmailUseCase,
      getAuthStateChangesUseCase: mockGetAuthStateChangesUseCase,
      updateProfileUseCase: mockUpdateProfileUseCase,
    );
  });

  tearDown(() {
    authStateController.close();
    authBloc.close();
  });

  test('initial state should be AuthInitial', () {
    expect(authBloc.state, AuthInitial());
  });

  group('LoginRequested', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';

    blocTest<AuthBloc, AuthState>(
      'should emit [AuthLoading] when login is requested',
      build: () {
        when(() => mockLoginUseCase(any())).thenAnswer((_) async => const Right(UserEntity(userId: '1', surname: '', firstName: '', email: '')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginRequested(email: tEmail, password: tPassword)),
      expect: () => [AuthLoading()],
    );
  });
}
