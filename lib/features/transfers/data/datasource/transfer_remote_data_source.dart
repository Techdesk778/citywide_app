import '../models/beneficiary_model.dart';
import '../models/transfer_quote_model.dart';

import '../models/transfer_result_model.dart';

abstract class TransferRemoteDataSource {
  Future<BeneficiaryModel> validateAccount(String accountNumber, String bankCode);
  Future<TransferQuoteModel> getQuote(double amount, String currency);
  Future<TransferResultModel> sendMoney(Map<String, dynamic> payload);
  Future<List<BeneficiaryModel>> fetchRemoteBeneficiaries();
}
