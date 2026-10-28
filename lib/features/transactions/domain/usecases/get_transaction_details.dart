import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionDetails implements UseCase<Transaction, String> {
  final TransactionRepository repository;

  GetTransactionDetails(this.repository);

  @override
  Future<Either<Failure, Transaction>> call(String transactionId) async {
    return await repository.getTransactionDetails(transactionId);
  }
}
