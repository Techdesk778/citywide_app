import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../bloc/transactions_bloc.dart';
import '../bloc/transactions_event.dart';
import '../bloc/transactions_state.dart';
import '../../domain/entities/transaction.dart';

class TransactionDetailsPage extends StatefulWidget {
  final String transactionId;

  const TransactionDetailsPage({super.key, required this.transactionId});

  @override
  State<TransactionDetailsPage> createState() => _TransactionDetailsPageState();
}

class _TransactionDetailsPageState extends State<TransactionDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<TransactionsBloc>().add(FetchTransactionDetailsEvent(widget.transactionId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text('Transaction Receipt', style: TextStyle(color: Colors.white)),
      ),
      body: BlocBuilder<TransactionsBloc, TransactionsState>(
        builder: (context, state) {
          final tx = state.selectedTransaction;

          if (state.status == TransactionsStatus.loading || tx == null) {
            return const Center(child: CircularProgressIndicator(color: AppColors.accentBlue));
          }

          final bool isDebit = tx.type == TransactionType.debit;

          return Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  '₦${tx.amount.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  tx.status.name.toUpperCase(),
                  style: TextStyle(
                    color: tx.status == TransactionStatus.success ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                _buildInfoRow('Transaction ID', tx.transactionId),
                _buildInfoRow('Category', tx.category),
                _buildInfoRow('Description', tx.description),
                _buildInfoRow('Recipient/Source', tx.recipientSourceInfo),
                _buildInfoRow('Date', '${tx.timestamp.toLocal()}'),
                _buildInfoRow('Type', isDebit ? 'Debit' : 'Credit'),
                const Spacer(),
                CustomPrimaryButton(
                  label: 'Share Receipt',
                  onTap: () {
                    Share.share(
                      'CityWide Transaction Receipt\nID: ${tx.transactionId}\nAmount: ₦${tx.amount}\nStatus: ${tx.status.name}',
                    );
                  },
                ),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
