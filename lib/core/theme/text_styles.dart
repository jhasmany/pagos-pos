import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Display / Large titles
  static TextStyle displayLarge({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: -0.5,
      );

  // Heading / Large amount display
  static TextStyle headingLarge({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: color,
      );

  // Amount display (big number)
  static TextStyle amountLarge({Color color = AppColors.secondary}) =>
      GoogleFonts.poppins(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: color,
      );

  // Heading / Medium
  static TextStyle headingMedium({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // Heading / Small
  static TextStyle headingSmall({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // Body / Large
  static TextStyle bodyLarge({Color color = AppColors.textPrimary}) =>
      GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: color,
      );

  // Body / Medium (default)
  static TextStyle bodyMedium({Color color = AppColors.textPrimary}) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: color,
      );

  // Body / Small
  static TextStyle bodySmall({Color color = AppColors.textSecondary}) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: color,
      );

  // Label / Large (buttons)
  static TextStyle labelLarge({Color color = AppColors.textPrimary}) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // Label / Small (chips, badges)
  static TextStyle labelSmall({Color color = AppColors.textSecondary}) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: color,
      );
}
