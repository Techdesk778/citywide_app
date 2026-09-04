import '../../../../core/usecases/usecase.dart';
import '../entities/app_user.dart';
import '../repo/auth_repository.dart';

class SignUpUseCase implements UseCase<UserEntity, SignUpParams> {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  @override
  Future<UserEntity> call(SignUpParams params) async {
    return await repository.signUp(
      surname: params.surname,
      firstName: params.firstName,
      email: params.email,
      password: params.password,
    );
  }
}

class SignUpParams {
  final String surname;
  final String firstName;
  final String email;
  final String password;

  SignUpParams({
    required this.surname,
    required this.firstName,
    required this.email,
    required this.password,
  });
}
