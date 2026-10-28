import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/transfer_request.dart';
import '../entities/transfer_result.dart';
import '../repositories/transfer_repository.dart';

class ProcessTransfer implements UseCase<TransferResult, TransferRequest> {
  final TransferRepository repository;

  ProcessTransfer(this.repository);

  @override
  Future<Either<Failure, TransferResult>> call(TransferRequest params) async {
    return await repository.processTransfer(request: params);
  }
}
