import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/kyc_repository.dart';

class VerifyBvnNinParams extends Equatable {
  final String bvn;
  final String? nin;

  const VerifyBvnNinParams({required this.bvn, this.nin});

  @override
  List<Object?> get props => [bvn, nin];
}

class VerifyBvnNin implements UseCase<bool, VerifyBvnNinParams> {
  final KYCRepository repository;

  VerifyBvnNin(this.repository);

  @override
  Future<Either<Failure, bool>> call(VerifyBvnNinParams params) async {
    return await repository.verifyBvnNin(
      bvn: params.bvn,
      nin: params.nin,
    );
  }
}
