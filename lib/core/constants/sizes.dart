import 'package:flutter/material.dart';

class AppSizes {
  AppSizes._();

  // Padding & Margin Grid Scale
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Component Specific Geometric Limits
  static const double radiusSm = 8.0;   // Cards, Category filter pills, List elements
  static const double radiusMd = 16.0;  // Core Settings group tiles
  static const double radiusLg = 24.0;  // Main layout presentation elements & Hero action buttons

  // Multi-Device Structural Breakpoints
  static const double maxMobileWidth = 600.0;
  static const double maxTabletWidth = 950.0;

  // Adaptive Layout Helper Constraints
  static const double mainContentMaxWidth = 550.0;
}