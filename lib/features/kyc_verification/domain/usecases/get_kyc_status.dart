import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import '../entities/kyc_status.dart';
import '../repositories/kyc_repository.dart';

class GetKYCStatus implements UseCase<KYCStatusEntity, NoParams> {
  final KYCRepository repository;

  GetKYCStatus(this.repository);

  @override
  Future<Either<Failure, KYCStatusEntity>> call(NoParams params) async {
    return await repository.getKYCStatus();
  }
}
