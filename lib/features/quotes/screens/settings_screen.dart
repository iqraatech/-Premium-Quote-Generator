import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/theme/typography.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Read the current global scale multiplier
    final double scale = settings.fontSizeMultiplier;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SETTINGS',
          style: AppTypography.authorStyle.copyWith(
            color: isDark ? Colors.white : AppColors.primary,
            fontSize: 18 * scale, // Dynamically Scaled
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.md),
        children: [
          // PREFERENCES SECTION
          _buildSectionHeader(context, "PREFERENCES", scale),
          Card(
            color: isDark ? const Color(0xff2d221c) : AppColors.cardBg,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
            child: Column(
              children: [
                SwitchListTile(
                  activeColor: AppColors.secondary,
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: Text(
                    'Dark Mode',
                    style: AppTypography.authorStyle.copyWith(fontSize: 15 * scale, fontStyle: FontStyle.normal), // Dynamically Scaled
                  ),
                  subtitle: Text(
                    'Switch between high contrast modes',
                    style: AppTypography.navLabelStyle.copyWith(fontSize: 12 * scale), // Dynamically Scaled
                  ),
                  value: settings.isDarkMode,
                  onChanged: (val) => ref.read(settingsControllerProvider.notifier).toggleDarkMode(val),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.format_size_rounded),
                  title: Text(
                    'Font Size Scaling',
                    style: AppTypography.authorStyle.copyWith(fontSize: 15 * scale, fontStyle: FontStyle.normal), // Dynamically Scaled
                  ),
                  subtitle: Slider(
                    activeColor: AppColors.secondary,
                    inactiveColor: AppColors.accent.withOpacity(0.3),
                    min: 0.8,
                    max: 1.4,
                    divisions: 3,
                    value: settings.fontSizeMultiplier,
                    onChanged: (val) => ref.read(settingsControllerProvider.notifier).updateFontSize(val),
                  ),
                  trailing: Text(
                    "${(settings.fontSizeMultiplier * 100).toInt()}%",
                    style: AppTypography.navLabelStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 12 * scale), // Dynamically Scaled
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.lg),

          // LEGAL & PRIVACY SECTION
          _buildSectionHeader(context, "LEGAL", scale),
          Card(
            color: isDark ? const Color(0xff2d221c) : AppColors.cardBg,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: Text(
                'Privacy Policy',
                style: AppTypography.authorStyle.copyWith(fontSize: 15 * scale, fontStyle: FontStyle.normal), // Dynamically Scaled
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => _showTextModal(
                  context,
                  "Privacy Policy",
                  "Your premium curation ecosystem runs fully isolated locally. We track zero personal telemetry data, do not communicate analytics metrics outwards to secondary target endpoints, and keep your selected curated quote cache securely written behind device sandboxing partitions.",
                  scale
              ),
            ),
          ),
          const SizedBox(height: AppSizes.lg),

          // ABOUT SECTION
          _buildSectionHeader(context, "ABOUT", scale),
          Card(
            color: isDark ? const Color(0xff2d221c) : AppColors.cardBg,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(
                    'App Version',
                    style: AppTypography.authorStyle.copyWith(fontSize: 15 * scale, fontStyle: FontStyle.normal), // Dynamically Scaled
                  ),
                  trailing: Text(
                    '1.0.0 Stable',
                    style: AppTypography.navLabelStyle.copyWith(fontSize: 12 * scale), // Dynamically Scaled
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.developer_mode_rounded),
                  title: Text(
                    'Developer Portfolio',
                    style: AppTypography.authorStyle.copyWith(fontSize: 15 * scale, fontStyle: FontStyle.normal), // Dynamically Scaled
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => _showTextModal(
                      context,
                      "About Wordsmith",
                      "Wordsmith is an enterprise-grade minimal compilation design architecture constructed using Flutter 3.x, Riverpod state patterns, and strict Clean Architecture paradigms for premium micro-typography representation.",
                      scale
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String text, double scale) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSizes.sm, bottom: AppSizes.sm),
      child: Text(
        text,
        style: AppTypography.navLabelStyle.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.secondary,
          letterSpacing: 1.2,
          fontSize: 12 * scale, // Dynamically Scaled
        ),
      ),
    );
  }

  void _showTextModal(BuildContext context, String title, String bodyText, double scale) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSizes.radiusLg)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppSizes.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.quoteStyle.copyWith(fontSize: 22 * scale)), // Dynamically Scaled
            const SizedBox(height: AppSizes.md),
            Text(
              bodyText,
              style: AppTypography.authorStyle.copyWith(fontSize: 14 * scale, fontStyle: FontStyle.normal, height: 1.5), // Dynamically Scaled
            ),
            const SizedBox(height: AppSizes.xl),
          ],
        ),
      ),
    );
  }
}