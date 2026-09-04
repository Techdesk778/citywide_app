import '../models/account_model.dart';

abstract class AccountLocalDataSource {
  Future<AccountModel?> getCachedAccount();
  Future<void> cacheAccount(AccountModel account);
  Future<void> clearCache();
}

class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  AccountModel? _cachedAccount;

  @override
  Future<AccountModel?> getCachedAccount() async {
    return _cachedAccount;
  }

  @override
  Future<void> cacheAccount(AccountModel account) async {
    _cachedAccount = account;
  }

  @override
  Future<void> clearCache() async {
    _cachedAccount = null;
  }
}