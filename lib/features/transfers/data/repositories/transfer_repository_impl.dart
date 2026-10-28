import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../domain/entities/beneficiary.dart';
import '../../domain/entities/transfer_fee_quote.dart';
import '../../domain/entities/transfer_request.dart';
import '../../domain/entities/transfer_result.dart';
import '../../domain/repositories/transfer_repository.dart';
import '../datasource/transfer_local_data_source.dart';
import '../datasource/transfer_remote_data_source.dart';

class TransferRepositoryImpl implements TransferRepository {
  final TransferRemoteDataSource remoteDataSource;
  final TransferLocalDataSource localDataSource;

  TransferRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Beneficiary>> validateAccountNumber({
    required String accountNumber,
    required String bankCode,
  }) async {
    try {
      final beneficiary = await remoteDataSource.validateAccount(accountNumber, bankCode);
      return Right(beneficiary);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TransferFeeQuote>> getTransferFee({
    required double amount,
    required String currency,
  }) async {
    try {
      final quote = await remoteDataSource.getQuote(amount, currency);
      return Right(quote);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TransferResult>> processTransfer({
    required TransferRequest request,
  }) async {
    try {
      final payload = {
        'account_number': request.beneficiary.accountNumber,
        'bank_code': request.beneficiary.bankCode,
        'amount': request.amount,
        'remark': request.remark,
      };
      final result = await remoteDataSource.sendMoney(payload);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Beneficiary>>> getSavedBeneficiaries() async {
    try {
      // Try cache first
      final cached = await localDataSource.getCachedBeneficiaries();
      if (cached.isNotEmpty) return Right(cached);

      // Fallback to remote
      final remote = await remoteDataSource.fetchRemoteBeneficiaries();
      await localDataSource.cacheBeneficiaries(remote);
      return Right(remote);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
