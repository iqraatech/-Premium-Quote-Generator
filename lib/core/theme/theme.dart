import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.cardBg,
        error: Colors.redAccent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.titleStyle,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0x20622B14),
        thickness: 1,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.textLight,
        secondary: AppColors.textMutedDark,
        surface: AppColors.cardBgDark,
        error: Colors.redAccent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.titleStyle.copyWith(color: AppColors.textLight),
        iconTheme: const IconThemeData(color: AppColors.textLight),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0x20E4D6A9),
        thickness: 1,
      ),
    );
  }
}