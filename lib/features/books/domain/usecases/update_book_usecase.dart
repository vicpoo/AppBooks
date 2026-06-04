// lib/features/books/domain/usecases/update_book_usecase.dart

import '../entities/book.dart';
import '../repositories/book_repository.dart';

class UpdateBookUseCase {
  final BookRepository _repository;

  UpdateBookUseCase(this._repository);

  Future<Book> execute({
    required int id,
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    String? bookPath,
    bool deleteImage = false,
  }) async {
    if (name.isEmpty) {
      throw Exception('El nombre del libro es requerido');
    }

    return await _repository.updateBook(
      id: id,
      name: name,
      description: description,
      userId: userId,
      imagePath: imagePath,
      bookPath: bookPath,
      deleteImage: deleteImage,
    );
  }
}