import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.richNavy,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.richNavy,
        primary: AppColors.accentBlue,
        secondary: AppColors.accentGreen,
        error: AppColors.errorRed,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textPrimary),
        bodyMedium: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }
}