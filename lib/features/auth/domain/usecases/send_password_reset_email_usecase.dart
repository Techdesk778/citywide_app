import '../../../../core/usecases/usecase.dart';
import '../repo/auth_repository.dart';

class SendPasswordResetEmailUseCase implements UseCase<void, String> {
  final AuthRepository repository;

  SendPasswordResetEmailUseCase(this.repository);

  @override
  Future<void> call(String email) async {
    return await repository.sendPasswordResetEmail(email);
  }
}
