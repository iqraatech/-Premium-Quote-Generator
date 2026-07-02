import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:premium_quote_generator/features/quotes/screens/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/storage_service.dart';
import 'core/theme/theme.dart';
import 'features/quotes/controllers/settings_controller.dart';
import 'features/quotes/screens/navigation_wrapper.dart';

void main() async {
  // Ensure native binding layers are fully prepared before disk lookups
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the low-level on-device flash memory container
  final sharedPreferences = await SharedPreferences.getInstance();
  final storageService = StorageService(sharedPreferences);

  runApp(
    ProviderScope(
      overrides: [
        // Inject the concrete, active instance into our global dependency graph
        storageServiceProvider.overrideWithValue(storageService),
      ],
      child: const PremiumQuoteApp(),
    ),
  );
}

class PremiumQuoteApp extends ConsumerWidget {
  const PremiumQuoteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Dynamically react to theme changes handled inside our persistent manager
    final settingsState = ref.watch(settingsControllerProvider);

    return MaterialApp(
      title: 'Wordsmith Premium',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // Drive systemic brightness rules via the state configuration matrix
      themeMode: settingsState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const SplashScreen(),
    );
  }
}