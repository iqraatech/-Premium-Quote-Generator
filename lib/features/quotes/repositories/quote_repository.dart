import '../models/quote_model.dart';
import '../services/quote_service.dart';

abstract class IQuoteRepository {
  Future<QuoteModel> fetchRandomQuote();
  Future<List<QuoteModel>> fetchAllQuotes();
}

class QuoteRepository implements IQuoteRepository {
  final QuoteService _quoteService;

  QuoteRepository(this._quoteService);

  @override
  Future<QuoteModel> fetchRandomQuote() {
    return _quoteService.getRandomQuote();
  }

  @override
  Future<List<QuoteModel>> fetchAllQuotes() {
    return _quoteService.getAllQuotes();
  }
}