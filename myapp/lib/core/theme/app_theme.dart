import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryBrand,
      scaffoldBackgroundColor: AppColors.lightBg,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryBrand,
        secondary: AppColors.accentBrand,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightArabicText,
        error: AppColors.errorRed,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(color: AppColors.lightArabicText, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.outfit(color: AppColors.lightArabicText),
        bodyMedium: GoogleFonts.outfit(color: AppColors.lightSecondaryText),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightBg,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.lightArabicText),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryBrand,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryBrand,
        secondary: AppColors.accentBrand,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkArabicText,
        error: AppColors.errorRed,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(color: AppColors.darkArabicText, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.outfit(color: AppColors.darkArabicText),
        bodyMedium: GoogleFonts.outfit(color: AppColors.darkSecondaryText),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBg,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.darkArabicText),
      ),
    );
  }

  // Custom text style for Arabic
  static TextStyle arabicStyle({double fontSize = 24, bool isDark = true}) {
    return GoogleFonts.amiri(
      fontSize: fontSize,
      color: isDark ? AppColors.darkArabicText : AppColors.lightArabicText,
      height: 1.8,
    );
  }
}
