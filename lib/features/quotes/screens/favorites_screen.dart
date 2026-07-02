import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/theme/typography.dart';
import '../controllers/quote_controller.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  // FIXED: Added WidgetRef ref to the parameters list
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('FAVORITE INSIGHTS', style: AppTypography.authorStyle.copyWith(color: AppColors.primary, fontSize: 18)),
      ),
      body: favorites.isEmpty
          ? Center(
        child: Text(
          "Your curation ecosystem is currently empty.",
          style: AppTypography.authorStyle.copyWith(color: AppColors.textLight),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(AppSizes.md),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final quote = favorites[index];
          return Card(
            color: AppColors.cardBg,
            // FIXED: Changed from .bottom() to .only(bottom: ...)
            margin: const EdgeInsets.only(bottom: AppSizes.md),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusSm)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(AppSizes.md),
              title: Text('"${quote.text}"', style: AppTypography.quoteStyle.copyWith(fontSize: 16)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: AppSizes.sm),
                child: Text(quote.author, style: AppTypography.authorStyle.copyWith(fontSize: 13)),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline_rounded, color: AppColors.primary),
                onPressed: () => ref.read(favoritesProvider.notifier).toggleFavorite(quote),
              ),
            ),
          );
        },
      ),
    );
  }
}