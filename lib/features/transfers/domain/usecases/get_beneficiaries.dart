import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/beneficiary.dart';
import '../repositories/transfer_repository.dart';

class GetBeneficiaries implements UseCase<List<Beneficiary>, NoParams> {
  final TransferRepository repository;

  GetBeneficiaries(this.repository);

  @override
  Future<Either<Failure, List<Beneficiary>>> call(NoParams params) async {
    return await repository.getSavedBeneficiaries();
  }
}
