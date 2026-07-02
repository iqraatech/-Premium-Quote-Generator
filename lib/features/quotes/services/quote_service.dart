import 'dart:math';
import '../models/quote_model.dart';

class QuoteService {
  // Production Local JSON Database Matrix with Category Tags
  final List<QuoteModel> _localDatabase = [
    const QuoteModel(
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
      category: "Work",
    ),
    const QuoteModel(
      text: "In the middle of every difficulty lies opportunity.",
      author: "Albert Einstein",
      category: "Wisdom",
    ),
    const QuoteModel(
      text: "Do what you can, with what you have, where you are.",
      author: "Theodore Roosevelt",
      category: "Life",
    ),
    const QuoteModel(
      text: "It always seems impossible until it's done.",
      author: "Nelson Mandela",
      category: "Inspiration",
    ),
    const QuoteModel(
      text: "The best way to predict the future is to create it.",
      author: "Peter Drucker",
      category: "Inspiration",
    ),
    const QuoteModel(
      text: "Simplicity is the ultimate sophistication.",
      author: "Leonardo da Vinci",
      category: "Wisdom",
    ),
    const QuoteModel(
      text: "Action is the foundational key to all success.",
      author: "Pablo Picasso",
      category: "Work",
    ),
  ];

  /// Simulates fetching a fully randomized offline quote from the database.
  Future<QuoteModel> getRandomQuote() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Smooth animation preparation gap
    final random = Random();
    return _localDatabase[random.nextInt(_localDatabase.length)];
  }

  /// Retrieves the absolute list of quotes written into local memory storage.
  Future<List<QuoteModel>> getAllQuotes() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_localDatabase);
  }
}