import 'dart:io';
import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';

class LivenessCameraView extends StatelessWidget {
  final VoidCallback onCapturePressed;
  final String? imagePath;

  const LivenessCameraView({
    super.key,
    required this.onCapturePressed,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imagePath != null && imagePath!.isNotEmpty;

    return Column(
      children: [
        Container(
          height: 320,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accentBlue.withValues(alpha: 0.5), width: 2),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (hasImage)
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.file(
                    File(imagePath!),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                )
              else
                Container(
                  height: 240,
                  width: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(120),
                    border: Border.all(color: AppColors.accentBlue, width: 3),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.face_rounded,
                      size: 80,
                      color: Colors.white24,
                    ),
                  ),
                ),
              Positioned(
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    hasImage ? 'Real-time Facial Image Captured' : 'Position face inside the oval frame',
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        CustomPrimaryButton(
          label: hasImage ? 'Retake Realtime Face Scan' : 'Open Front Camera & Scan Face',
          onTap: onCapturePressed,
        ),
      ],
    );
  }
}
