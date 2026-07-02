import 'package:flutter/services.dart';

class HapticService {
  HapticService._();

  /// Fires a light tactile click pattern suited for standard navigation or option toggles.
  static Future<void> lightImpact() async {
    await HapticFeedback.lightImpact();
  }

  /// Fires a medium selection tick pattern designed for key actionable state confirmation triggers.
  static Future<void> selectionClick() async {
    await HapticFeedback.selectionClick();
  }

  /// Fires a heavy confirmation bounce sequence for success states or premium curation selections.
  static Future<void> successImpact() async {
    await HapticFeedback.vibrate();
  }
}