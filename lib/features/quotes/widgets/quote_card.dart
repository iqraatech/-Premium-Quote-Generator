import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/theme/typography.dart';
import '../models/quote_model.dart';

class QuoteCard extends StatelessWidget {
  final QuoteModel quote;
  final Animation<double> scaleAnimation;

  const QuoteCard({
    super.key,
    required this.quote,
    required this.scaleAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: scaleAnimation,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSizes.xl),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          border: Border.all(color: AppColors.accent.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.format_quote_rounded,
              size: 48,
              color: AppColors.accent,
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              quote.text,
              style: AppTypography.quoteStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 24,
                  height: 1,
                  color: AppColors.secondary.withOpacity(0.5),
                ),
                const SizedBox(width: AppSizes.sm),
                Flexible(
                  child: Text(
                    quote.author,
                    style: AppTypography.authorStyle,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Container(
                  width: 24,
                  height: 1,
                  color: AppColors.secondary.withOpacity(0.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}