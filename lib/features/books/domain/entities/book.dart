//book.dart
class Book {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final String bookUrl;
  final int userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Book({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.bookUrl,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  String get formattedDate {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }
}
