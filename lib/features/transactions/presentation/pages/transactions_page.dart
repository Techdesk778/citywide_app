import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/transactions_bloc.dart';
import '../bloc/transactions_event.dart';
import '../bloc/transactions_state.dart';
import '../../domain/entities/transaction.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  @override
  void initState() {
    super.initState();
    context.read<TransactionsBloc>().add(FetchTransactionsEvent());
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive.of(context);

    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Transaction History',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<TransactionsBloc, TransactionsState>(
        builder: (context, state) {
          if (state.status == TransactionsStatus.loading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.accentBlue));
          }

          if (state.status == TransactionsStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? 'Failed to load history',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state.transactions.isEmpty) {
            return const Center(
              child: Text('No transactions yet', style: TextStyle(color: Colors.white54)),
            );
          }

          return ListView.builder(
            itemCount: state.transactions.length,
            padding: EdgeInsets.all(res.setSpacing(16)),
            itemBuilder: (context, index) {
              final tx = state.transactions[index];
              return _buildTransactionTile(tx);
            },
          );
        },
      ),
    );
  }

  Widget _buildTransactionTile(Transaction tx) {
    final bool isDebit = tx.type == TransactionType.debit;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () => context.push('/transaction-details', extra: tx.transactionId),
        leading: CircleAvatar(
          backgroundColor: isDebit 
              ? Colors.red.withValues(alpha: 0.1) 
              : Colors.green.withValues(alpha: 0.1),
          child: Icon(
            isDebit ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
            color: isDebit ? Colors.red : Colors.green,
            size: 20,
          ),
        ),
        title: Text(
          tx.description,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          '${tx.timestamp.day}/${tx.timestamp.month}/${tx.timestamp.year}',
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        trailing: Text(
          '${isDebit ? '-' : '+'} ₦${tx.amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: isDebit ? Colors.red : Colors.green,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
