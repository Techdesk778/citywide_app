import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/escrow_transaction.dart';
import '../bloc/escrow_bloc.dart';
import '../bloc/escrow_event.dart';
import '../bloc/escrow_state.dart';

class EscrowHomePage extends StatefulWidget {
  const EscrowHomePage({super.key});

  @override
  State<EscrowHomePage> createState() => _EscrowHomePageState();
}

class _EscrowHomePageState extends State<EscrowHomePage> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    final userId = authState is Authenticated ? authState.user.userId : 'usr_123';
    context.read<EscrowBloc>().add(FetchActiveEscrowsEvent(userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Escrow Protection', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<EscrowBloc, EscrowState>(
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.accentBlue, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.shield_outlined, color: AppColors.accentBlue, size: 28),
                            SizedBox(width: 10),
                            Text('Secure Buyer & Seller Protection', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text('Funds stay safely locked in escrow until both parties confirm delivery and release the payment receipt.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: CustomPrimaryButton(
                                label: 'Local Escrow (₦100 Fee)',
                                onTap: () => context.push('/escrow/local'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.champagneGold,
                                  side: const BorderSide(color: AppColors.champagneGold),
                                  padding: const EdgeInsets.all(16),
                                ),
                                onPressed: () => context.push('/escrow/international'),
                                child: const Text('Intl Escrow (\$2 Fee)', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  const Text('Your Active Escrow Contracts', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),

                  if (state.status == EscrowStatusEnum.loading)
                    const Center(child: CircularProgressIndicator(color: AppColors.accentBlue))
                  else if (state.activeEscrows.isEmpty)
                    const Center(child: Text('No active escrow contracts.', style: TextStyle(color: Colors.white38)))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.activeEscrows.length,
                      itemBuilder: (context, index) {
                        final escrow = state.activeEscrows[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            onTap: () => context.push('/escrow/details'),
                            leading: CircleAvatar(
                              backgroundColor: escrow.type == EscrowType.local ? AppColors.accentBlue.withValues(alpha: 0.2) : Colors.amber.withValues(alpha: 0.2),
                              child: Icon(
                                escrow.type == EscrowType.local ? Icons.security_rounded : Icons.public_rounded,
                                color: escrow.type == EscrowType.local ? AppColors.accentBlue : Colors.amber,
                              ),
                            ),
                            title: Text(escrow.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text('${escrow.recipientName} • ${escrow.deliveryDuration}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('${escrow.currency} ${escrow.amount.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.champagneGold, fontWeight: FontWeight.bold)),
                                Text('Fee: ${escrow.currency == 'NGN' ? '₦100' : '\$2'}', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
