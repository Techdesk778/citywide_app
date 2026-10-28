import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../domain/entities/verification_document.dart';
import '../bloc/kyc_bloc.dart';
import '../bloc/kyc_event.dart';
import '../bloc/kyc_state.dart';
import '../widgets/document_picker_tile.dart';

class DocumentUploadPage extends StatefulWidget {
  const DocumentUploadPage({super.key});

  @override
  State<DocumentUploadPage> createState() => _DocumentUploadPageState();
}

class _DocumentUploadPageState extends State<DocumentUploadPage> {
  DocumentType _selectedType = DocumentType.nationalId;
  final _docNumberController = TextEditingController();
  String? _filePath;

  @override
  void dispose() {
    _docNumberController.dispose();
    super.dispose();
  }

  Future<void> _pickDocument() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );
      if (image != null) {
        setState(() {
          _filePath = image.path;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick document: $e'), backgroundColor: Colors.red),
      );
    }
  }

  void _submit() {
    if (_docNumberController.text.trim().isEmpty || _filePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter document number and attach a file.')),
      );
      return;
    }

    context.read<KYCBloc>().add(
          UploadGovernmentIdEvent(
            documentType: _selectedType,
            documentNumber: _docNumberController.text.trim(),
            filePath: _filePath!,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Government ID Upload', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<KYCBloc, KYCState>(
        listener: (context, state) {
          if (state.status == KYCStepStatus.success && state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
            context.pop();
          } else if (state.status == KYCStepStatus.failure && state.errorMessage != null) {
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
                  const Text('Select Document Type', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<DocumentType>(
                        value: _selectedType,
                        dropdownColor: AppColors.surfaceCard,
                        isExpanded: true,
                        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
                        items: const [
                          DropdownMenuItem(value: DocumentType.nationalId, child: Text('National Identity Card / NIN Slip', style: TextStyle(color: Colors.white))),
                          DropdownMenuItem(value: DocumentType.driversLicense, child: Text('Drivers License', style: TextStyle(color: Colors.white))),
                          DropdownMenuItem(value: DocumentType.internationalPassport, child: Text('International Passport', style: TextStyle(color: Colors.white))),
                          DropdownMenuItem(value: DocumentType.votersCard, child: Text('Voters Card', style: TextStyle(color: Colors.white))),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedType = val);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Document ID Number', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _docNumberController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter document number',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: AppColors.surfaceCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),
                  DocumentPickerTile(
                    title: 'Attach ID Card Image',
                    subtitle: 'Tap to pick clear front image of ID from gallery',
                    selectedFilePath: _filePath,
                    onTap: _pickDocument,
                  ),
                  const SizedBox(height: 36),
                  CustomPrimaryButton(
                    label: 'Submit Document',
                    isLoading: state.status == KYCStepStatus.loading,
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
