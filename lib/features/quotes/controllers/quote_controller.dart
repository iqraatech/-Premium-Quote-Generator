import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quote_model.dart';
import '../services/quote_service.dart';
import '../services/quote_repository.dart';

final quoteServiceProvider = Provider((ref) => QuoteService());

final quoteRepositoryProvider = Provider<IQuoteRepository>((ref) {
  final service = ref.read(quoteServiceProvider);
  return QuoteRepository(service);
});

final quoteControllerProvider = StateNotifierProvider<QuoteController, AsyncValue<QuoteModel>>((ref) {
  return QuoteController(ref.read(quoteRepositoryProvider));
});

final favoritesProvider = StateNotifierProvider<FavoritesController, List<QuoteModel>>((ref) {
  return FavoritesController();
});

class QuoteController extends StateNotifier<AsyncValue<QuoteModel>> {
  final IQuoteRepository _repository;

  QuoteController(this._repository) : super(const AsyncValue.loading()) {
    fetchRandomQuote();
  }

  Future<void> fetchRandomQuote() async {
    state = const AsyncValue.loading();
    try {
      final quote = await _repository.fetchRandomQuote();
      state = AsyncValue.data(quote);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  void syncFavoriteStatus(List<QuoteModel> favorites) {
    if (state.hasValue) {
      final currentQuote = state.value!;
      final isCurrentlyFav = favorites.any((q) => q.text == currentQuote.text);
      if (currentQuote.isFavorite != isCurrentlyFav) {
        state = AsyncValue.data(currentQuote.copyWith(isFavorite: isCurrentlyFav));
      }
    }
  }

  void toggleCurrentFavorite(WidgetRef ref) {
    if (state.hasValue) {
      final currentQuote = state.value!;
      final updated = currentQuote.copyWith(isFavorite: !currentQuote.isFavorite);
      state = AsyncValue.data(updated);
      ref.read(favoritesProvider.notifier).toggleFavorite(updated);
    }
  }
}

class FavoritesController extends StateNotifier<List<QuoteModel>> {
  FavoritesController() : super([]);

  void toggleFavorite(QuoteModel quote) {
    if (state.any((q) => q.text == quote.text)) {
      state = state.where((q) => q.text != quote.text).toList();
    } else {
      state = [...state, quote.copyWith(isFavorite: true)];
    }
  }
}