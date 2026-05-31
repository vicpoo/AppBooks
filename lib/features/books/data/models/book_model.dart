//book_model.dart
import '../../domain/entities/book.dart';

class BookModel {
  final int idBook;
  final String name;
  final String description;
  final String imageUrl;
  final String bookUrl;
  final int idUser;
  final DateTime createdAt;
  final DateTime updatedAt;

  BookModel({
    required this.idBook,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.bookUrl,
    required this.idUser,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      idBook: json['id_book'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      bookUrl: json['book_url'] ?? '',
      idUser: json['id_user'] ?? json['userId'] ?? 0,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }

  Book toEntity() {
    return Book(
      id: idBook,
      name: name,
      description: description,
      imageUrl: imageUrl,
      bookUrl: bookUrl,
      userId: idUser,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}