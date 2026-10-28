import 'transfer_remote_data_source.dart';
import '../models/beneficiary_model.dart';
import '../models/transfer_quote_model.dart';
import '../models/transfer_result_model.dart';

class TransferRemoteDataSourceImpl implements TransferRemoteDataSource {
  @override
  Future<BeneficiaryModel> validateAccount(String accountNumber, String bankCode) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return BeneficiaryModel(
      beneficiaryId: 'res_123',
      fullName: 'Jane Doe',
      accountNumber: accountNumber,
      bankName: 'Test Bank',
      bankCode: bankCode,
    );
  }

  @override
  Future<TransferQuoteModel> getQuote(double amount, String currency) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return TransferQuoteModel(
      amount: amount,
      fee: 10.0,
      totalToPay: amount + 10.0,
      currency: currency,
    );
  }

  @override
  Future<TransferResultModel> sendMoney(Map<String, dynamic> payload) async {
    await Future.delayed(const Duration(seconds: 1));
    return TransferResultModel(
      transactionId: 'TXN_${DateTime.now().millisecondsSinceEpoch}',
      reference: 'REF_${DateTime.now().microsecondsSinceEpoch}',
      amount: (payload['amount'] as num).toDouble(),
      status: 'success',
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<List<BeneficiaryModel>> fetchRemoteBeneficiaries() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const BeneficiaryModel(
        beneficiaryId: '1',
        fullName: 'John Smith',
        accountNumber: '1122334455',
        bankName: 'CityWide Bank',
        bankCode: '001',
      ),
    ];
  }
}
