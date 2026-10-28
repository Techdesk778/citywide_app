import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/app_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
    String? phoneNumber,
  });

  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  Future<Either<Failure, void>> sendPasswordResetEmail(String email);
  Stream<UserEntity?> get authStateChanges;
  Future<Either<Failure, UserEntity>> updateProfile({String? displayName, String? photoUrl});
}
