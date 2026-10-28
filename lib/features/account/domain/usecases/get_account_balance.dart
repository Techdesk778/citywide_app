
import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';

import '../entities/account_entity.dart';
import '../repositories/account_repository.dart';

class GetAccountBalance {
  final AccountRepository repository;

  GetAccountBalance(this.repository);

  Future<Either<Failure, AccountEntity>> call({
    String? accountId,
    bool forceRefresh = false,
  }) async {
    return await repository.getAccountDetails(
      accountId: accountId,
      forceRefresh: forceRefresh,
    );
  }
}