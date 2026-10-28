import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_auth_state_changes_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/send_password_reset_email_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SignUpUseCase signUpUseCase;
  final LogoutUseCase logoutUseCase;
  final SendPasswordResetEmailUseCase sendPasswordResetEmailUseCase;
  final GetAuthStateChangesUseCase getAuthStateChangesUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  StreamSubscription? _authSubscription;

  AuthBloc({
    required this.loginUseCase,
    required this.signUpUseCase,
    required this.logoutUseCase,
    required this.sendPasswordResetEmailUseCase,
    required this.getAuthStateChangesUseCase,
    required this.updateProfileUseCase,
  }) : super(AuthInitial()) {
    // Event Handlers
    on<AuthStatusChanged>(_onAuthStatusChanged);
    on<LoginRequested>(_onLoginRequested);
    on<SignUpRequested>(_onSignUpRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<PasswordResetRequested>(_onPasswordResetRequested);
    on<ProfileUpdateRequested>(_onProfileUpdateRequested);

    // Reactive Stream Listener
    _authSubscription = getAuthStateChangesUseCase().listen((user) {
      add(AuthStatusChanged(user));
    });
  }

  void _onAuthStatusChanged(AuthStatusChanged event, Emitter<AuthState> emit) {
    // If we are currently loading (e.g. attempting a login), ignore the first null
    // emission from the stream to prevent jumping back to the login screen prematurely.
    if (event.user == null && state is AuthLoading) return;

    if (event.user != null) {
      emit(Authenticated(event.user!));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _onLoginRequested(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await loginUseCase(LoginParams(email: event.email, password: event.password));
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => null, // State will be updated by authStateChanges listener
    );
  }

  Future<void> _onSignUpRequested(SignUpRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await signUpUseCase(SignUpParams(
      surname: event.surname,
      firstName: event.firstName,
      email: event.email,
      password: event.password,
      phoneNumber: event.phoneNumber,
    ));
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => null, // State will be updated by authStateChanges listener
    );
  }

  Future<void> _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) async {
    final result = await logoutUseCase(NoParams());
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => null, // State will be updated by authStateChanges listener
    );
  }

  Future<void> _onPasswordResetRequested(PasswordResetRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await sendPasswordResetEmailUseCase(event.email);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthPasswordResetSent()),
    );
  }

  Future<void> _onProfileUpdateRequested(ProfileUpdateRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await updateProfileUseCase(UpdateProfileParams(
      displayName: event.displayName,
      photoUrl: event.photoUrl,
    ));
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => null, // State will be updated by authStateChanges listener
    );
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
