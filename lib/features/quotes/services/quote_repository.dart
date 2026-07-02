import '../models/quote_model.dart';
import 'quote_service.dart';

abstract class IQuoteRepository {
  Future<QuoteModel> fetchRandomQuote();
}

class QuoteRepository implements IQuoteRepository {
  final QuoteService _remoteService;

  QuoteRepository(this._remoteService);

  @override
  Future<QuoteModel> fetchRandomQuote() {
    return _remoteService.getRandomQuote();
  }
}