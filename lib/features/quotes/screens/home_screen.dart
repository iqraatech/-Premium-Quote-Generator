import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/theme/typography.dart';
import '../../../shared/widgets/premium_button.dart';
import '../controllers/quote_controller.dart';
import '../widgets/quote_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnimation = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );
    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _triggerCardAnimation() {
    _scaleController.reset();
    _scaleController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final quoteState = ref.watch(quoteControllerProvider);

    // Missing Feature Added: Keep favorite icon perfectly in sync if un-favorited from other tabs
    ref.listen<List<dynamic>>(favoritesProvider, (previous, next) {
      ref.read(quoteControllerProvider.notifier).syncFavoriteStatus(ref.read(favoritesProvider));
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'WORDSMITH',
          style: AppTypography.authorStyle.copyWith(color: AppColors.primary, fontSize: 20, letterSpacing: 2),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > AppSizes.maxMobileWidth;

          return Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: isDesktop ? 550 : double.infinity),
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: quoteState.when(
                        loading: () => const CircularProgressIndicator(color: AppColors.primary),
                        error: (error, _) => Text('Error loading insights.', style: AppTypography.authorStyle),
                        data: (quote) {
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            transitionBuilder: (Widget child, Animation<double> animation) {
                              return FadeTransition(opacity: animation, child: child);
                            },
                            child: QuoteCard(
                              key: ValueKey(quote.text),
                              quote: quote,
                              scaleAnimation: _scaleAnimation,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if (quoteState.hasValue) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ActionButton(
                          icon: quoteState.value!.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          color: quoteState.value!.isFavorite ? Colors.red.shade700 : AppColors.primary,
                          onPressed: () => ref.read(quoteControllerProvider.notifier).toggleCurrentFavorite(ref),
                        ),
                        const SizedBox(width: AppSizes.md),
                        _ActionButton(
                          icon: Icons.copy_rounded,
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: '"${quoteState.value!.text}" — ${quoteState.value!.author}'));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text('Copied architectural beauty to clipboard.'),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: AppSizes.md),
                        _ActionButton(
                          icon: Icons.share_rounded,
                          onPressed: () => Share.share('"${quoteState.value!.text}" — ${quoteState.value!.author}'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.xl),
                  ],
                  PremiumButton(
                    label: "DISCOVER QUOTE",
                    icon: Icons.refresh_rounded,
                    onPressed: () {
                      _triggerCardAnimation();
                      ref.read(quoteControllerProvider.notifier).fetchRandomQuote();
                    },
                  ),
                  const SizedBox(height: AppSizes.xl),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _ActionButton({
    required this.icon,
    required this.onPressed,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: AppColors.cardBg,
        padding: const EdgeInsets.all(AppSizes.md),
        side: BorderSide(color: AppColors.accent.withOpacity(0.2)),
      ),
      icon: Icon(icon, color: color, size: 24),
      onPressed: onPressed,
    );
  }
}