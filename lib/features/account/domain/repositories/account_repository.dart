import 'package:dartz/dartz.dart';
import 'package:citywide_dev/features/account/domain/entities/account_entity.dart';

import '../../../../core/failures/failure.dart';

abstract class AccountRepository {
  Future<Either<Failure, AccountEntity>> getAccountDetails ({
   String? accountId,
   bool forceRefresh = false,
});
}