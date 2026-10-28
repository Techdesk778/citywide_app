import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BvnNinForm extends StatefulWidget {
  final Function(String bvn, String? nin) onSubmit;
  final bool isLoading;

  const BvnNinForm({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<BvnNinForm> createState() => _BvnNinFormState();
}

class _BvnNinFormState extends State<BvnNinForm> {
  final _formKey = GlobalKey<FormState>();
  final _bvnController = TextEditingController();
  final _ninController = TextEditingController();

  @override
  void dispose() {
    _bvnController.dispose();
    _ninController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit(
        _bvnController.text.trim(),
        _ninController.text.trim().isEmpty ? null : _ninController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bank Verification Number (BVN)',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _bvnController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(11)],
            style: const TextStyle(color: Colors.white, fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Enter 11-digit BVN',
              hintStyle: const TextStyle(color: Colors.white24),
              filled: true,
              fillColor: AppColors.surfaceCard,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
            validator: (value) {
              if (value == null || value.length != 11) {
                return 'Please enter a valid 11-digit BVN';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'National Identity Number (NIN - Optional)',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _ninController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(11)],
            style: const TextStyle(color: Colors.white, fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Enter 11-digit NIN',
              hintStyle: const TextStyle(color: Colors.white24),
              filled: true,
              fillColor: AppColors.surfaceCard,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 32),
          CustomPrimaryButton(
            label: 'Verify BVN / NIN',
            isLoading: widget.isLoading,
            onTap: _submit,
          ),
        ],
      ),
    );
  }
}
