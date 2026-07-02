import 'package:flutter/material.dart';
import '../constants/sizes.dart';

extension BuildContextExt on BuildContext {
  // Theme shortcut getters - using 'this' directly as the BuildContext instance
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;

  // Responsive layout configuration queries
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isMobile => screenWidth <= AppSizes.maxMobileWidth;
  bool get isTablet => screenWidth > AppSizes.maxMobileWidth && screenWidth <= AppSizes.maxTabletWidth;
  bool get isDesktop => screenWidth > AppSizes.maxTabletWidth;

  /// Restricts extreme stretching on wide screens (tablets/desktops/web) by matching Figma limits.
  double get responsiveWidth => isMobile ? screenWidth : AppSizes.mainContentMaxWidth;
}