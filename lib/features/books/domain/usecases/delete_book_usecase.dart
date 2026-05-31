//delete_book_usecase.dart
import '../repositories/book_repository.dart';

class DeleteBookUseCase {
  final BookRepository _repository;

  DeleteBookUseCase(this._repository);

  Future<void> execute(int id) async {
    if (id <= 0) {
      throw Exception('ID inválido');
    }
    await _repository.deleteBook(id);
  }
}