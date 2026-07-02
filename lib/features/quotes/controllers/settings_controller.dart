import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/storage_service.dart';
import '../models/settings_state.dart';

// Top-level dependency providers initialized inside main.dart bootstrap context
final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError('StorageService must be overridden inside the ProviderScope');
});

final settingsControllerProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) {
  final storageService = ref.read(storageServiceProvider);
  return SettingsController(storageService);
});

class SettingsController extends StateNotifier<SettingsState> {
  final StorageService _storageService;

  SettingsController(this._storageService)
      : super(SettingsState(
    isDarkMode: _storageService.getDarkMode(),
    fontSizeMultiplier: _storageService.getFontScale(),
  ));

  /// Switches the application interface between Light and Dark design tokens.
  void toggleDarkMode(bool value) {
    _storageService.setDarkMode(value);
    state = state.copyWith(isDarkMode: value);
  }

  /// Adjusts text layouts globally according to an accessibility scale value.
  void updateFontSize(double multiplier) {
    _storageService.setFontScale(multiplier);
    state = state.copyWith(fontSizeMultiplier: multiplier);
  }
}