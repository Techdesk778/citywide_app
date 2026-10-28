import 'package:equatable/equatable.dart';
import '../../domain/entities/app_user.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthStatusChanged extends AuthEvent {
  final UserEntity? user;
  const AuthStatusChanged(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  const LoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class SignUpRequested extends AuthEvent {
  final String surname;
  final String firstName;
  final String email;
  final String password;
  final String? phoneNumber;

  const SignUpRequested({
    required this.surname,
    required this.firstName,
    required this.email,
    required this.password,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [surname, firstName, email, password, phoneNumber];
}

class LogoutRequested extends AuthEvent {}

class PasswordResetRequested extends AuthEvent {
  final String email;
  const PasswordResetRequested(this.email);

  @override
  List<Object?> get props => [email];
}

class ProfileUpdateRequested extends AuthEvent {
  final String? displayName;
  final String? photoUrl;

  const ProfileUpdateRequested({this.displayName, this.photoUrl});

  @override
  List<Object?> get props => [displayName, photoUrl];
}
