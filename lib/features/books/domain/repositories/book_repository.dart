// lib/features/books/domain/repositories/book_repository.dart

import '../entities/book.dart';

abstract class BookRepository {
  Future<List<Book>> getAllBooks();
  Future<List<Book>> getMyBooks(int userId);
  Future<Book> createBook({
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    required String bookPath,
  });
  Future<void> deleteBook(int id);
  // NUEVO MÉTODO
  Future<Book> updateBook({
    required int id,
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    String? bookPath,
    bool deleteImage = false,
  });
}