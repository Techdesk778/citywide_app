import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/ajo_group.dart';
import '../bloc/ajo_bloc.dart';
import '../bloc/ajo_event.dart';
import '../bloc/ajo_state.dart';

class CreateThriftPage extends StatefulWidget {
  const CreateThriftPage({super.key});

  @override
  State<CreateThriftPage> createState() => _CreateThriftPageState();
}

class _CreateThriftPageState extends State<CreateThriftPage> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _phoneController = TextEditingController();
  ContributionFrequency _frequency = ContributionFrequency.weekly;
  String _autoDebitDay = 'Friday';
  final List<String> _invitedPhones = [];

  List<String> get _autoDebitOptions {
    switch (_frequency) {
      case ContributionFrequency.daily:
        return ['Everyday'];
      case ContributionFrequency.weekly:
        return ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
      case ContributionFrequency.monthly:
        return ['1st of Month', '5th of Month', '10th of Month', '15th of Month', '20th of Month', '25th of Month', 'Last Day of Month'];
    }
  }

  void _onFrequencyChanged(ContributionFrequency newFreq) {
    setState(() {
      _frequency = newFreq;
      final options = _autoDebitOptions;
      if (!options.contains(_autoDebitDay)) {
        _autoDebitDay = options.first;
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _addPhone() {
    final phone = _phoneController.text.trim();
    if (phone.isNotEmpty) {
      setState(() {
        _invitedPhones.add(phone);
        _phoneController.clear();
      });
    }
  }

  void _submit() {
    final name = _nameController.text.trim();
    final amount = double.tryParse(_amountController.text) ?? 0.0;

    if (name.isEmpty || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all required fields.')));
      return;
    }

    final authState = context.read<AuthBloc>().state;
    final adminId = authState is Authenticated ? authState.user.userId : 'usr_admin';
    final adminName = authState is Authenticated ? authState.user.firstName : 'Admin';

    context.read<AjoBloc>().add(
          CreateThriftGroupEvent(
            name: name,
            frequency: _frequency,
            autoDebitDay: _autoDebitDay,
            fixedAmount: amount,
            adminUserId: adminId,
            adminName: adminName,
            invitedPhoneNumbers: _invitedPhones,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Create Thrift Savings', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<AjoBloc, AjoState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
            context.pop();
            context.push('/ajo/thrift-dashboard');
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
                  const Text('Thrift Group Name', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. safeNigeria Thrift Pool',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Fixed Contribution Amount (Admin Set)', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      hintText: '₦ 5,000',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Frequency', style: TextStyle(color: Colors.white70, fontSize: 14)),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<ContributionFrequency>(
                                  value: _frequency,
                                  dropdownColor: AppColors.surfaceCard,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
                                  items: ContributionFrequency.values
                                      .map((f) => DropdownMenuItem(
                                            value: f,
                                            child: Text(f.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 13)),
                                          ))
                                      .toList(),
                                  onChanged: (val) {
                                    if (val != null) _onFrequencyChanged(val);
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Auto-Debit Day', style: TextStyle(color: Colors.white70, fontSize: 14)),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _autoDebitDay,
                                  dropdownColor: AppColors.surfaceCard,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
                                  items: _autoDebitOptions
                                      .map((d) => DropdownMenuItem(value: d, child: Text(d, style: const TextStyle(color: Colors.white, fontSize: 12))))
                                      .toList(),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _autoDebitDay = val);
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  const Text('Invite Members by Phone Number', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'e.g. 08023456789',
                            hintStyle: const TextStyle(color: Colors.white24),
                            filled: true,
                            fillColor: AppColors.surfaceCard,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filled(
                        onPressed: _addPhone,
                        icon: const Icon(Icons.add_rounded),
                        style: IconButton.styleFrom(backgroundColor: AppColors.accentBlue),
                      ),
                    ],
                  ),
                  if (_invitedPhones.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: _invitedPhones
                          .map((p) => Chip(
                                label: Text(p, style: const TextStyle(color: Colors.white, fontSize: 12)),
                                backgroundColor: AppColors.surfaceCard,
                                deleteIconColor: Colors.white54,
                                onDeleted: () => setState(() => _invitedPhones.remove(p)),
                              ))
                          .toList(),
                    ),
                  ],

                  const SizedBox(height: 36),
                  CustomPrimaryButton(
                    label: state.status == AjoStatus.loading ? 'Creating...' : 'Create Thrift Group',
                    isLoading: state.status == AjoStatus.loading,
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
