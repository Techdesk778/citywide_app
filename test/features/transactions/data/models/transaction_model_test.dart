import 'package:citywide_dev/features/transactions/data/models/transaction_model.dart';
import 'package:citywide_dev/features/transactions/domain/entities/transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tDate = DateTime(2026, 9, 13);
  final tTransactionModel = TransactionModel(
    transactionId: 'TXN_001',
    amount: 5000.0,
    type: TransactionType.debit,
    category: 'Transfer',
    description: 'Test Transfer',
    timestamp: tDate,
    status: TransactionStatus.success,
    recipientSourceInfo: '2233445566',
  );

  group('TransactionModel', () {
    test('should be a subclass of Transaction entity', () {
      expect(tTransactionModel, isA<Transaction>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'transaction_id': 'TXN_001',
        'amount': 5000.0,
        'type': 'debit',
        'category': 'Transfer',
        'description': 'Test Transfer',
        'timestamp': tDate.toIso8601String(),
        'status': 'success',
        'recipient_source_info': '2233445566',
      };

      final result = TransactionModel.fromJson(jsonMap);

      expect(result, tTransactionModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tTransactionModel.toJson();

      final expectedMap = {
        'transaction_id': 'TXN_001',
        'amount': 5000.0,
        'type': 'debit',
        'category': 'Transfer',
        'description': 'Test Transfer',
        'timestamp': tDate.toIso8601String(),
        'status': 'success',
        'recipient_source_info': '2233445566',
      };

      expect(result, expectedMap);
    });
  });
}
