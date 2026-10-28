import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_next_button.dart';
import 'package:citywide_dev/features/transfers/presentation/widgets/transfer_recipient_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/transfer_flow/transfer_flow_bloc.dart';
import '../bloc/transfer_flow/transfer_flow_event.dart';
import '../bloc/transfer_flow/transfer_flow_state.dart';

class TransferConfirmPage extends StatefulWidget {
  const TransferConfirmPage({super.key});

  @override
  State<TransferConfirmPage> createState() => _TransferConfirmPageState();
}

class _TransferConfirmPageState extends State<TransferConfirmPage> {
  final List<TextEditingController> _pinControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var controller in _pinControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _currentPin => _pinControllers.map((c) => c.text).join();

  void _onPinChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferFlowBloc, TransferFlowState>(
      listener: (context, state) {
        if (state.status == TransferStatus.success) {
          context.pushReplacement('/transfer-success');
        } else if (state.status == TransferStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Transfer failed')),
          );
        }
      },
      child: BlocBuilder<TransferFlowBloc, TransferFlowState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.deepMidnight,
            appBar: AppBar(
              backgroundColor: AppColors.surfaceCard,
              leading: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_ios, size: 25, color: AppColors.textPrimary),
              ),
              title: const Text(
                'Confirm Transfer',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    TransferRecipientSummary(
                      name: state.recipientName ?? 'Recipient',
                      details: 'Amount: ₦ ${state.amount?.toStringAsFixed(2)}',
                    ),
                    const SizedBox(height: 60),
                    const Text(
                      'Enter Transaction PIN',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(4, (index) => _buildPinBox(index)),
                    ),
                    const SizedBox(height: 60),
                    TransferNextButton(
                      label: 'Send Money',
                      enabled: _currentPin.length == 4 && state.status != TransferStatus.loading,
                      onPressed: () {
                        context.read<TransferFlowBloc>().add(ConfirmTransferEvent(_currentPin));
                      },
                    ),
                    if (state.status == TransferStatus.loading)
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: CircularProgressIndicator(color: AppColors.accentBlue),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPinBox(int index) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextField(
        controller: _pinControllers[index],
        focusNode: _focusNodes[index],
        obscureText: true,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(1)],
        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        onChanged: (value) => _onPinChanged(index, value),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.surfaceCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: _pinControllers[index].text.isNotEmpty ? AppColors.accentBlue : Colors.transparent,
              width: 2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }
}
