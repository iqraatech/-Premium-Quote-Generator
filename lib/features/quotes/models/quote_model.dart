class QuoteModel {
  final String text;
  final String author;
  final String category;
  final bool isFavorite;

  const QuoteModel({
    required this.text,
    required this.author,
    required this.category,
    this.isFavorite = false,
  });

  QuoteModel copyWith({
    String? text,
    String? author,
    String? category,
    bool? isFavorite,
  }) {
    return QuoteModel(
      text: text ?? this.text,
      author: author ?? this.author,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
      'category': category,
      'isFavorite': isFavorite,
    };
  }

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      text: json['text'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is QuoteModel &&
              runtimeType == other.runtimeType &&
              text == other.text &&
              author == other.author;

  @override
  int get hashCode => text.hashCode ^ author.hashCode;
}