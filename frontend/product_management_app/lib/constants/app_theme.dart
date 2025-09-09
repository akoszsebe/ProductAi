import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors (Neutral palette to match Figma)
  static const Color primary = Color(0xFF000000); // Black
  static const Color primaryLight = Color(0xFF374151); // Gray-700
  static const Color primaryDark = Color(0xFF000000); // Black

  // Secondary Colors (Neutral)
  static const Color secondary = Color(0xFF6B7280); // Gray-500
  static const Color secondaryLight = Color(0xFF9CA3AF); // Gray-400
  static const Color secondaryDark = Color(0xFF374151); // Gray-700

  // Background Colors
  static const Color background = Color(0xFFFAFAFA); // Very light gray
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceVariant = Color(0xFFF5F5F5); // Light gray

  // Text Colors
  static const Color textPrimary = Color(0xFF000000); // Black
  static const Color textSecondary = Color(0xFF6B7280); // Gray-500
  static const Color textTertiary = Color(0xFF9CA3AF); // Gray-400

  // Action Colors (Minimal colors)
  static const Color success = Color(0xFF059669); // Dark green
  static const Color warning = Color(0xFFD97706); // Amber-600
  static const Color error = Color(0xFFDC2626); // Red-600
  static const Color info = Color(0xFF374151); // Gray-700

  // Border Colors
  static const Color border = Color(0xFFE5E7EB); // Gray-200
  static const Color borderLight = Color(0xFFF3F4F6); // Gray-100

  // Shadow Colors
  static const Color shadow = Color(0x0A000000);
  static const Color shadowLight = Color(0x05000000);
}

class AppTypography {
  static const String fontFamily = 'Inter';

  // Headers
  static const TextStyle h1 = TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary, fontFamily: fontFamily);

  static const TextStyle h2 = TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontFamily: fontFamily);

  static const TextStyle h3 = TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontFamily: fontFamily);

  // Body Text
  static const TextStyle bodyLarge = TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary, fontFamily: fontFamily);

  static const TextStyle bodyMedium = TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondary, fontFamily: fontFamily);

  static const TextStyle bodySmall = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textTertiary, fontFamily: fontFamily);

  // Labels
  static const TextStyle labelLarge = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary, fontFamily: fontFamily);

  static const TextStyle labelMedium = TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary, fontFamily: fontFamily);
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppBorderRadius {
  static const double sm = 6.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double full = 999.0;
}

class AppShadows {
  static const List<BoxShadow> sm = [BoxShadow(color: AppColors.shadow, offset: Offset(0, 1), blurRadius: 2, spreadRadius: 0)];

  static const List<BoxShadow> md = [
    BoxShadow(color: AppColors.shadow, offset: Offset(0, 4), blurRadius: 6, spreadRadius: -1),
    BoxShadow(color: AppColors.shadowLight, offset: Offset(0, 2), blurRadius: 4, spreadRadius: -1),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(color: AppColors.shadow, offset: Offset(0, 10), blurRadius: 15, spreadRadius: -3),
    BoxShadow(color: AppColors.shadowLight, offset: Offset(0, 4), blurRadius: 6, spreadRadius: -2),
  ];
}
