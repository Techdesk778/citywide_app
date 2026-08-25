import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repo/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  StreamSubscription? _authSubscription;

  AuthCubit({required this.authRepository}) : super(AuthInitial()) {
    _authSubscription = authRepository.authStateChanges.listen((user) {
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      await authRepository.login(email: email, password: password);
      // State is handled by authStateChanges listener
    } catch (e) {
      emit(AuthError(_cleanErrorMessage(e)));
    }
  }

  Future<void> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      await authRepository.signUp(
        surname: surname,
        firstName: firstName,
        email: email,
        password: password,
      );
      // State is handled by authStateChanges listener
    } catch (e) {
      emit(AuthError(_cleanErrorMessage(e)));
    }
  }

  Future<void> logout() async {
    try {
      await authRepository.logout();
      // State is handled by authStateChanges listener
    } catch (e) {
      emit(AuthError(_cleanErrorMessage(e)));
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    emit(AuthLoading());
    try {
      await authRepository.sendPasswordResetEmail(email);
      emit(AuthPasswordResetSent());
    } catch (e) {
      emit(AuthError(_cleanErrorMessage(e)));
    }
  }

  String _cleanErrorMessage(Object e) {
    final str = e.toString();
    if (str.startsWith('Exception: ')) {
      return str.replaceFirst('Exception: ', '');
    }
    return str;
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}