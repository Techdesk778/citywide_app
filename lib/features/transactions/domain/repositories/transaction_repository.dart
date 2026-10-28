import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<Either<Failure, List<Transaction>>> getTransactions();
  Future<Either<Failure, Transaction>> getTransactionDetails(String transactionId);
}
