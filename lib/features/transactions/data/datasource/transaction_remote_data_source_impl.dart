import 'transaction_remote_data_source.dart';
import '../models/transaction_model.dart';
import '../../domain/entities/transaction.dart';

class TransactionRemoteDataSourceImpl implements TransactionRemoteDataSource {
  @override
  Future<List<TransactionModel>> getTransactions() async {
    // Simulated network delay
    await Future.delayed(const Duration(milliseconds: 700));
    
    return [
      TransactionModel(
        transactionId: 'TXN_001',
        amount: 5000.0,
        type: TransactionType.debit,
        category: 'Transfer',
        description: 'Transfer to John Doe',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: TransactionStatus.success,
        recipientSourceInfo: '2233445566',
      ),
      TransactionModel(
        transactionId: 'TXN_002',
        amount: 15000.0,
        type: TransactionType.credit,
        category: 'Deposit',
        description: 'Salary Deposit',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        status: TransactionStatus.success,
        recipientSourceInfo: 'Acme Corp',
      ),
      TransactionModel(
        transactionId: 'TXN_003',
        amount: 2500.0,
        type: TransactionType.debit,
        category: 'Utility',
        description: 'Electricity Bill',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        status: TransactionStatus.pending,
        recipientSourceInfo: 'IKEDC',
      ),
    ];
  }

  @override
  Future<TransactionModel> getTransactionDetails(String transactionId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return TransactionModel(
      transactionId: transactionId,
      amount: 5000.0,
      type: TransactionType.debit,
      category: 'Transfer',
      description: 'Transfer to John Doe',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      status: TransactionStatus.success,
      recipientSourceInfo: '2233445566',
    );
  }
}
