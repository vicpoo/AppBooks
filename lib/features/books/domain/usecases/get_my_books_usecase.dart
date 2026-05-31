//get_my_books_usecase.dart
import '../entities/book.dart';
import '../repositories/book_repository.dart';

class GetMyBooksUseCase {
  final BookRepository _repository;

  GetMyBooksUseCase(this._repository);

  Future<List<Book>> execute(int userId) async {
    return await _repository.getMyBooks(userId);
  }
}