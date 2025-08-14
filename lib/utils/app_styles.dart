import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppStyles {
  /// Global text theme using Google Fonts (Poppins).
  static TextTheme textTheme = TextTheme(
    displayLarge: GoogleFonts.poppins(
      fontSize: 48, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    titleLarge: GoogleFonts.poppins(
      fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    titleMedium: GoogleFonts.poppins(
      fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    bodyLarge: GoogleFonts.poppins(
      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
    bodyMedium: GoogleFonts.poppins(
      fontSize: 14, color: AppColors.textSecondary),
    labelLarge: GoogleFonts.poppins(
      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.light),
  );

  /// Common card radius
  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(16));

  /// Input decoration base — tweak once, applies everywhere
  static InputDecoration inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.4),
      ),
    );
  }
}
