import '../models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<void> cacheTransactions(List<TransactionModel> transactions);
  Future<List<TransactionModel>> getCachedTransactions();
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  List<TransactionModel> _cache = [];

  @override
  Future<void> cacheTransactions(List<TransactionModel> transactions) async {
    _cache = transactions;
  }

  @override
  Future<List<TransactionModel>> getCachedTransactions() async {
    return _cache;
  }
}
