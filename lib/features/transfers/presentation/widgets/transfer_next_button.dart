import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TransferNextButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;
  final String label;

  const TransferNextButton({
    super.key,
    required this.enabled,
    required this.onPressed,
    this.label = 'Next',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accentGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          disabledBackgroundColor: Colors.grey.withValues(alpha: 0.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: enabled ? Colors.grey.shade300 : Colors.grey.shade800,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: enabled ? Colors.black : Colors.white24,
                  size: 20,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
