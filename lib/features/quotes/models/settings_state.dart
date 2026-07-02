class SettingsState {
  final bool isDarkMode;
  final double fontSizeMultiplier;

  const SettingsState({
    required this.isDarkMode,
    required this.fontSizeMultiplier,
  });

  SettingsState copyWith({
    bool? isDarkMode,
    double? fontSizeMultiplier,
  }) {
    return SettingsState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      fontSizeMultiplier: fontSizeMultiplier ?? this.fontSizeMultiplier,
    );
  }
}