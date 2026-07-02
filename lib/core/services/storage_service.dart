import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../features/quotes/models/quote_model.dart';

class StorageService {
  final SharedPreferences _prefs;

  static const String _keyDarkMode = 'prefs_dark_mode';
  static const String _keyFontScale = 'prefs_font_scale';
  static const String _keyFavorites = 'prefs_favorite_quotes';

  StorageService(this._prefs);

  // --- Settings Persistence ---
  bool getDarkMode() => _prefs.getBool(_keyDarkMode) ?? false;
  Future<void> setDarkMode(bool value) => _prefs.setBool(_keyDarkMode, value);

  double getFontScale() => _prefs.getDouble(_keyFontScale) ?? 1.0;
  Future<void> setFontScale(double value) => _prefs.setDouble(_keyFontScale, value);

  // --- Curated Favorites Persistence ---
  List<QuoteModel> getFavorites() {
    final List<String>? cachedStrings = _prefs.getStringList(_keyFavorites);
    if (cachedStrings == null) return [];

    try {
      return cachedStrings
          .map((item) => QuoteModel.fromJson(jsonDecode(item) as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<QuoteModel> favorites) {
    final List<String> serializedList = favorites
        .map((quote) => jsonEncode(quote.toJson()))
        .toList();
    return _prefs.setStringList(_keyFavorites, serializedList);
  }
}