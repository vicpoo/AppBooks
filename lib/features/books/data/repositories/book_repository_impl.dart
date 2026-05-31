//book_repository_impl.dart
import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';
import '../datasources/book_remote_datasource.dart';

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDatasource _remoteDatasource;

  BookRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<Book>> getAllBooks() async {
    final books = await _remoteDatasource.getAllBooks();
    return books.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Book>> getMyBooks(int userId) async {
    final books = await _remoteDatasource.getMyBooks(userId);
    return books.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Book> createBook({
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    required String bookPath,
  }) async {
    final book = await _remoteDatasource.createBook(
      name: name,
      description: description,
      userId: userId,
      imagePath: imagePath,
      bookPath: bookPath,
    );
    return book.toEntity();
  }

  @override
  Future<void> deleteBook(int id) async {
    await _remoteDatasource.deleteBook(id);
  }
}