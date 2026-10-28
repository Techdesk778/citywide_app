
import 'package:dartz/dartz.dart';

import '../../../../core/failures/failure.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_data_source.dart';
import '../datasources/account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource remoteDataSource;
  final AccountLocalDataSource localDataSource;

  AccountRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, AccountEntity>> getAccountDetails({
    String? accountId,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh) {
      try {
        final cached = await localDataSource.getCachedAccount();
        if (cached != null) return Right(cached);
      } catch (_) {
        // Cache read miss/failure fallbacks gracefully to remote
      }
    }

    try {
      final remoteModel = await remoteDataSource.fetchAccountDetails(accountId: accountId);
      await localDataSource.cacheAccount(remoteModel);
      return Right(remoteModel);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}