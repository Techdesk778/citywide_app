import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../bloc/kyc_bloc.dart';
import '../bloc/kyc_event.dart';
import '../bloc/kyc_state.dart';
import '../widgets/liveness_camera_view.dart';

class LivenessDetectionPage extends StatefulWidget {
  const LivenessDetectionPage({super.key});

  @override
  State<LivenessDetectionPage> createState() => _LivenessDetectionPageState();
}

class _LivenessDetectionPageState extends State<LivenessDetectionPage> {
  final ImagePicker _picker = ImagePicker();
  String? _capturedImagePath;

  Future<void> _openCameraAndScanFace() async {
    try {
      // Force hardware camera only (ImageSource.camera)
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
        imageQuality: 85,
      );

      if (photo != null) {
        setState(() {
          _capturedImagePath = photo.path;
        });
        if (!mounted) return;
        context.read<KYCBloc>().add(ProcessLivenessCheckEvent(imagePath: photo.path));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to launch hardware camera: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Realtime Liveness Check', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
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
                children: [
                  const Text(
                    'Realtime Facial Scan',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ensure good lighting. Tapping the button below will open your front phone camera directly to capture your face in real time.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 32),
                  if (state.status == KYCStepStatus.loading)
                    const Center(child: CircularProgressIndicator(color: AppColors.accentBlue))
                  else
                    LivenessCameraView(
                      imagePath: _capturedImagePath,
                      onCapturePressed: _openCameraAndScanFace,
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
