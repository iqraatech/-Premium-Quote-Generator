import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

class AppTypography {
  AppTypography._();

  // Core Editorial Fonts (Playfair Display)
  static TextStyle get quoteStyle => GoogleFonts.playfairDisplay(
    fontSize: 26.0,
    fontWeight: FontWeight.bold,
    height: 1.4,
    color: AppColors.textDark,
  );

  static TextStyle get authorStyle => GoogleFonts.poppins(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.italic,
    letterSpacing: 0.5,
    color: AppColors.textMuted,
  );

  // Core Functional System Fonts (Poppins)
  static TextStyle get titleStyle => GoogleFonts.poppins(
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
    color: AppColors.primary,
  );

  static TextStyle get buttonStyle => GoogleFonts.poppins(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.0,
    color: Colors.white,
  );

  static TextStyle get navLabelStyle => GoogleFonts.poppins(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textMuted,
  );

  static TextStyle get sectionHeaderStyle => GoogleFonts.poppins(
    fontSize: 13.0,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: AppColors.secondary,
  );

  static TextStyle get bodyStyle => GoogleFonts.poppins(
    fontSize: 14.0,
    fontWeight: FontWeight.normal,
    height: 1.5,
    color: AppColors.textDark,
  );
}