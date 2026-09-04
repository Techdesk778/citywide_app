import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingText extends StatelessWidget {
  final String title;
  final String description;
  final bool showHeartIcon;

  const OnboardingText({
    super.key,
    required this.title,
    required this.description,
    this.showHeartIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.openSans(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        if (showHeartIcon)
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.openSans(
                fontSize: 16,
                color: AppColors.accentBlue,
                height: 1.4,
              ),
              children: [
                TextSpan(text: description),
                const WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.only(left: 4.0),
                    child: Icon(
                      Icons.favorite_rounded,
                      color: AppColors.oxbloodRed,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.openSans(
              fontSize: 14,
              color: AppColors.accentBlue,
            ),
          ),
      ],
    );
  }
}