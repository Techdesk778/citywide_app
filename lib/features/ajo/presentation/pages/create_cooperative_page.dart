import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/ajo_group.dart';
import '../bloc/ajo_bloc.dart';
import '../bloc/ajo_event.dart';
import '../bloc/ajo_state.dart';

class CreateCooperativePage extends StatefulWidget {
  const CreateCooperativePage({super.key});

  @override
  State<CreateCooperativePage> createState() => _CreateCooperativePageState();
}

class _CreateCooperativePageState extends State<CreateCooperativePage> {
  final _nameController = TextEditingController();
  final _cacCertController = TextEditingController();
  bool _isCacRegistered = true;
  ContributionFrequency _frequency = ContributionFrequency.monthly;

  @override
  void dispose() {
    _nameController.dispose();
    _cacCertController.dispose();
    super.dispose();
  }

  Future<void> _pickCacCertificate() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _cacCertController.text = image.path);
    }
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter cooperative name.')));
      return;
    }

    final authState = context.read<AuthBloc>().state;
    final adminId = authState is Authenticated ? authState.user.userId : 'usr_admin';
    final adminName = authState is Authenticated ? authState.user.firstName : 'President';

    context.read<AjoBloc>().add(
          CreateCooperativeGroupEvent(
            name: name,
            isCacRegistered: _isCacRegistered,
            cacCertificateUrl: _cacCertController.text.isEmpty ? null : _cacCertController.text,
            frequency: _frequency,
            adminUserId: adminId,
            adminName: adminName,
            invitedPhoneNumbers: const [],
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Create Cooperative Society', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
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
            context.push('/ajo/coop-dashboard');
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
                  const Text('Cooperative Society Name', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. Lagos Traders Cooperative Society',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Registered Under Laws of Nigeria (CAC)?', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<bool>(
                          title: const Text('Yes (Registered)', style: TextStyle(color: Colors.white, fontSize: 13)),
                          value: true,
                          groupValue: _isCacRegistered,
                          onChanged: (val) => setState(() => _isCacRegistered = val!),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<bool>(
                          title: const Text('No (Unregistered)', style: TextStyle(color: Colors.white, fontSize: 13)),
                          value: false,
                          groupValue: _isCacRegistered,
                          onChanged: (val) => setState(() => _isCacRegistered = val!),
                        ),
                      ),
                    ],
                  ),
                  if (_isCacRegistered) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.accentBlue,
                        side: const BorderSide(color: AppColors.accentBlue),
                        padding: const EdgeInsets.all(16),
                      ),
                      onPressed: _pickCacCertificate,
                      icon: const Icon(Icons.upload_file_rounded),
                      label: Text(_cacCertController.text.isNotEmpty ? 'Certificate Attached' : 'Upload CAC Certificate (PDF/Image)'),
                    ),
                  ],

                  const SizedBox(height: 36),
                  CustomPrimaryButton(
                    label: state.status == AjoStatus.loading ? 'Creating...' : 'Create Cooperative Group',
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
