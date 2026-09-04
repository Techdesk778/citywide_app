import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';

abstract class AuthRepository {
  Future<UserEntity> login({
   required String email,
   required String password,
});

  Future<UserEntity> signUp({
   required String surname,
   required String firstName,
   required String email,
   required String password,
});

  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
  Future<void> sendPasswordResetEmail(String email);
  Stream<UserEntity?> get authStateChanges;
  Future<UserEntity> updateProfile({String? displayName, String? photoUrl});
}