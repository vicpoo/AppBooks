//create_book_usecase.dart
import '../entities/book.dart';
import '../repositories/book_repository.dart';

class CreateBookUseCase {
  final BookRepository _repository;

  CreateBookUseCase(this._repository);

  Future<Book> execute({
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    required String bookPath,
  }) async {
    if (name.isEmpty) {
      throw Exception('El nombre del libro es requerido');
    }
    if (bookPath.isEmpty) {
      throw Exception('El archivo del libro es requerido');
    }

    return await _repository.createBook(
      name: name,
      description: description,
      userId: userId,
      imagePath: imagePath,
      bookPath: bookPath,
    );
  }
}