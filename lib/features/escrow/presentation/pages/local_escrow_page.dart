import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/escrow_bloc.dart';
import '../bloc/escrow_event.dart';
import '../bloc/escrow_state.dart';

class LocalEscrowPage extends StatefulWidget {
  const LocalEscrowPage({super.key});

  @override
  State<LocalEscrowPage> createState() => _LocalEscrowPageState();
}

class _LocalEscrowPageState extends State<LocalEscrowPage> {
  final _amountController = TextEditingController();
  final _accountController = TextEditingController();
  final _reasonController = TextEditingController();
  final _contactController = TextEditingController();
  final _durationController = TextEditingController(text: 'Monday (3 Days)');
  String _selectedCategory = 'Goods & Products';
  String _selectedBank = '058 - GTBank';
  String _verifiedRecipientName = '';

  @override
  void dispose() {
    _amountController.dispose();
    _accountController.dispose();
    _reasonController.dispose();
    _contactController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _verifyAccount(String number) {
    if (number.length == 10) {
      setState(() {
        _verifiedRecipientName = 'Peter Okon';
      });
    } else {
      setState(() {
        _verifiedRecipientName = '';
      });
    }
  }

  void _submit() {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final account = _accountController.text.trim();
    final reason = _reasonController.text.trim();
    final contact = _contactController.text.trim();

    if (amount <= 0 || account.isEmpty || contact.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all required escrow fields.')));
      return;
    }

    final authState = context.read<AuthBloc>().state;
    final userId = authState is Authenticated ? authState.user.userId : 'usr_123';

    context.read<EscrowBloc>().add(
          InitiateLocalEscrowEvent(
            category: _selectedCategory,
            amount: amount,
            recipientAccountNumber: account,
            bankCode: _selectedBank,
            reason: reason,
            recipientContact: contact,
            deliveryDuration: _durationController.text,
            initiatorUserId: userId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Initiate Local Escrow', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<EscrowBloc, EscrowState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
            context.pop();
            context.push('/escrow/details');
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red));
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Escrow Category', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedCategory,
                        dropdownColor: AppColors.surfaceCard,
                        isExpanded: true,
                        items: ['Goods & Products', 'Logistics & Freight', 'Food & Agricultural Produce', 'Electronics & Gadgets', 'Services & Freelance']
                            .map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(color: Colors.white, fontSize: 14))))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedCategory = val);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Escrow Amount (₦)', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      hintText: '₦ 10,000',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Recipient Bank Details', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _accountController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    onChanged: _verifyAccount,
                    decoration: InputDecoration(
                      hintText: '10-Digit Account Number',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  if (_verifiedRecipientName.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 16),
                        const SizedBox(width: 6),
                        Text('Account Name: $_verifiedRecipientName', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),

                  const Text('Recipient WhatsApp / Email for Invite Link', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _contactController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. 08101165193 or seller@domain.com',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Reason / Product Note', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _reasonController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. Shoe product delivery',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppColors.accentBlue.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: AppColors.accentBlue, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text('Fixed Local Escrow Protection Fee: ₦100', style: TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),
                  CustomPrimaryButton(
                    label: state.status == EscrowStatusEnum.loading ? 'Initiating...' : 'Initiate Local Escrow',
                    isLoading: state.status == EscrowStatusEnum.loading,
                    onTap: _submit,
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
