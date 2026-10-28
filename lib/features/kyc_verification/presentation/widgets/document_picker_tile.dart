import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class DocumentPickerTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? selectedFilePath;
  final VoidCallback onTap;

  const DocumentPickerTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.selectedFilePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasFile = selectedFilePath != null && selectedFilePath!.isNotEmpty;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasFile ? AppColors.accentBlue : Colors.white12,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (hasFile ? AppColors.accentBlue : Colors.white10).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                hasFile ? Icons.check_circle_rounded : Icons.upload_file_rounded,
                color: hasFile ? AppColors.accentBlue : Colors.white70,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hasFile ? selectedFilePath!.split('/').last : subtitle,
                    style: TextStyle(
                      color: hasFile ? AppColors.accentBlue : Colors.white54,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}
