import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/liveness_result.dart';
import '../repositories/kyc_repository.dart';

class ProcessLivenessParams extends Equatable {
  final String imagePath;

  const ProcessLivenessParams({required this.imagePath});

  @override
  List<Object?> get props => [imagePath];
}

class ProcessLivenessSelfie implements UseCase<LivenessResult, ProcessLivenessParams> {
  final KYCRepository repository;

  ProcessLivenessSelfie(this.repository);

  @override
  Future<Either<Failure, LivenessResult>> call(ProcessLivenessParams params) async {
    return await repository.processLivenessSelfie(imagePath: params.imagePath);
  }
}
