import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/ajo_repository.dart';

class ProcessPayoutParams extends Equatable {
  final String groupId;

  const ProcessPayoutParams({required this.groupId});

  @override
  List<Object?> get props => [groupId];
}

class ProcessThriftPayout implements UseCase<bool, ProcessPayoutParams> {
  final AjoRepository repository;

  ProcessThriftPayout(this.repository);

  @override
  Future<Either<Failure, bool>> call(ProcessPayoutParams params) async {
    return await repository.getUserAjoGroups(params.groupId).then(
          (res) => res.fold((f) => Left(f), (_) => const Right(true)),
        );
  }
}
