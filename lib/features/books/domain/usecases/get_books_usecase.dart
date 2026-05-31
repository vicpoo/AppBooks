//get_books_usecase.dart
import '../entities/book.dart';
import '../repositories/book_repository.dart';

class GetBooksUseCase {
  final BookRepository _repository;

  GetBooksUseCase(this._repository);

  Future<List<Book>> execute() async {
    return await _repository.getAllBooks();
  }
}