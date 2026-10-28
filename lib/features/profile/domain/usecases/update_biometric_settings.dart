import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/profile_repository.dart';

class UpdateBiometricSettings implements UseCase<void, bool> {
  final ProfileRepository repository;

  UpdateBiometricSettings(this.repository);

  @override
  Future<Either<Failure, void>> call(bool enabled) async {
    return await repository.updateBiometricSettings(enabled);
  }
}
