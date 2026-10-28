import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_bottom_nav.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_button.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_next_button.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_recipient_banner.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_recipient_summary.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_shortcut_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/transfer_flow/transfer_flow_bloc.dart';
import '../bloc/transfer_flow/transfer_flow_event.dart';
import '../bloc/transfer_flow/transfer_flow_state.dart';

class TransferCitywide extends StatefulWidget {
  const TransferCitywide({super.key});

  @override
  State<TransferCitywide> createState() => _TransferCitywideState();
}

class _TransferCitywideState extends State<TransferCitywide> {
  final _accountController = TextEditingController();
  final _amountController = TextEditingController();
  final _remarkController = TextEditingController();
  String? _selectedBank;

  final List<String> _banks = ['Access Bank', 'GTBank', 'Zenith Bank', 'UBA', 'First Bank'];

  @override
  void initState() {
    super.initState();
    _accountController.addListener(_onAccountNumberChanged);
  }

  @override
  void dispose() {
    _accountController.removeListener(_onAccountNumberChanged);
    _accountController.dispose();
    _amountController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  void _onAccountNumberChanged() {
    final text = _accountController.text;
    if (text.length == 10) {
      context.read<TransferFlowBloc>().add(
            ValidateAccountNumberEvent(
              accountNumber: text,
              bankCode: _selectedBank,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        leading: IconButton(
          onPressed: () {
            final state = context.read<TransferFlowBloc>().state;
            if (state.status == TransferStatus.selectingAmount) {
              context.read<TransferFlowBloc>().add(ResetTransferFlowEvent());
            } else {
              context.pop();
            }
          },
          icon: const Icon(Icons.arrow_back_ios, size: 25, color: AppColors.textPrimary),
        ),
        title: const Text(
          'Fund An Account',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: CustomBottomNav(
        initialIndex: 2,
        onItemSelected: (index) {
          if (index == 0) context.go('/home');
          if (index == 1) context.push('/cards');
          if (index == 3) context.push('/notifications');
          if (index == 4) context.push('/profile');
        },
      ),
      body: BlocListener<TransferFlowBloc, TransferFlowState>(
        listener: (context, state) {
          if (state.status == TransferStatus.confirming) {
            context.push('/transfer-confirm');
          }
        },
        child: BlocBuilder<TransferFlowBloc, TransferFlowState>(
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state.status != TransferStatus.selectingAmount)
                      _buildValidationView(state)
                    else
                      _buildAmountEntryView(state),
                    
                    const SizedBox(height: 25),
                    const TransferShortcutCards(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildValidationView(TransferFlowState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TransferButton(
                onTap: () => context.read<TransferFlowBloc>().add(const ChangeTransferTypeEvent(TransferType.citywide)),
                text: 'Citywide Account',
                isSelected: state.selectedType == TransferType.citywide,
                textColor: AppColors.textPrimary,
                color: AppColors.accentBlue,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: TransferButton(
                onTap: () => context.read<TransferFlowBloc>().add(const ChangeTransferTypeEvent(TransferType.other)),
                text: 'Other Bank Account',
                isSelected: state.selectedType == TransferType.other,
                textColor: AppColors.textPrimary,
                color: AppColors.champagneGold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        if (state.selectedType != TransferType.none) ...[
          const SizedBox(height: 40),
          const Text('Recipient Account Number', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          TextField(
            controller: _accountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
            style: const TextStyle(color: Colors.white, fontSize: 18),
            decoration: _inputDecoration('Enter 10 digits', state.status == TransferStatus.validatingAccount),
          ),
          if (state.selectedType == TransferType.other) ...[
            const SizedBox(height: 25),
            const Text('Select Recipient Bank', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10),
            _buildBankDropdown(),
          ],
          TransferRecipientBanner(
            name: state.recipientName,
            errorMessage: state.errorMessage,
          ),
          const SizedBox(height: 50),
          TransferNextButton(
            enabled: state.recipientName != null,
            onPressed: () => context.read<TransferFlowBloc>().add(ProceedToAmountEvent()),
          ),
        ],
      ],
    );
  }

  Widget _buildAmountEntryView(TransferFlowState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TransferRecipientSummary(
          name: state.recipientName ?? 'Recipient',
          details: '${state.selectedType == TransferType.citywide ? 'Citywide' : _selectedBank} • ${_accountController.text}',
        ),
        const SizedBox(height: 40),
        const Text('Enter Amount', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        TextField(
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          decoration: _inputDecoration('₦ 0.00', false),
        ),
        const SizedBox(height: 30),
        const Text('Remarks (Optional)', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        TextField(
          controller: _remarkController,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: _inputDecoration('What is this for?', false),
        ),
        const SizedBox(height: 50),
        TransferNextButton(
          enabled: true,
          onPressed: () {
            final amount = double.tryParse(_amountController.text) ?? 0;
            if (amount > 0) {
              context.read<TransferFlowBloc>().add(SetAmountEvent(amount: amount, remark: _remarkController.text));
            }
          },
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint, bool isLoading) {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.surfaceCard,
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white24),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      suffixIcon: isLoading
          ? const Padding(padding: EdgeInsets.all(12.0), child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accentBlue))
          : null,
    );
  }

  Widget _buildBankDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedBank,
          hint: const Text('Select Bank', style: TextStyle(color: Colors.white24)),
          dropdownColor: AppColors.surfaceCard,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
          items: _banks.map((bank) => DropdownMenuItem(value: bank, child: Text(bank, style: const TextStyle(color: Colors.white)))).toList(),
          onChanged: (val) {
            setState(() => _selectedBank = val);
            if (_accountController.text.length == 10) _onAccountNumberChanged();
          },
        ),
      ),
    );
  }
}
