import '../models/account_model.dart';

abstract class AccountRemoteDataSource {
  Future<AccountModel> fetchAccountDetails({String? accountId});
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  @override
  Future<AccountModel> fetchAccountDetails({String? accountId}) async {
    await Future.delayed(const Duration(milliseconds: 600));

    // Simulating remote payload
    return AccountModel(
      accountId: 'acc_88492019',
      accountNumber: '2084930291',
      accountName: 'John Obot',
      bankCode: '090110',
      bankName: 'CityWide',
      balance: 18500075, // ₦185,000.75
      currency: 'NGN',
      tierLevel: 'Tier 3',
      isRestricted: false,
      status: 'Active',
    );
  }
}