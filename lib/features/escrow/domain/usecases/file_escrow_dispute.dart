import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/escrow_repository.dart';

class FileDisputeParams extends Equatable {
  final String escrowId;
  final String reason;

  const FileDisputeParams({required this.escrowId, required this.reason});

  @override
  List<Object?> get props => [escrowId, reason];
}

class FileEscrowDispute implements UseCase<bool, FileDisputeParams> {
  final EscrowRepository repository;

  FileEscrowDispute(this.repository);

  @override
  Future<Either<Failure, bool>> call(FileDisputeParams params) async {
    return await repository.fileEscrowDispute(params.escrowId, params.reason);
  }
}
