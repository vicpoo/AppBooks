//book_provider.dart
import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';
import '../../domain/usecases/create_book_usecase.dart';
import '../../domain/usecases/get_books_usecase.dart';
import '../../domain/usecases/get_my_books_usecase.dart';
import '../../domain/usecases/delete_book_usecase.dart';

class BookProvider extends ChangeNotifier {
  final GetBooksUseCase _getBooksUseCase;
  final GetMyBooksUseCase _getMyBooksUseCase;
  final CreateBookUseCase _createBookUseCase;
  final DeleteBookUseCase _deleteBookUseCase;

  List<Book> _books = [];
  List<Book> _myBooks = [];
  bool _isLoading = false;
  String? _error;

  BookProvider({
    required GetBooksUseCase getBooksUseCase,
    required GetMyBooksUseCase getMyBooksUseCase,
    required CreateBookUseCase createBookUseCase,
    required DeleteBookUseCase deleteBookUseCase,
  }) : _getBooksUseCase = getBooksUseCase,
        _getMyBooksUseCase = getMyBooksUseCase,
        _createBookUseCase = createBookUseCase,
        _deleteBookUseCase = deleteBookUseCase;

  List<Book> get books => _books;
  List<Book> get myBooks => _myBooks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBooks() async {
    _setLoading(true);
    _clearError();

    try {
      _books = await _getBooksUseCase.execute();
      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      notifyListeners();
    }
  }

  Future<void> loadMyBooks(int userId) async {
    _setLoading(true);
    _clearError();

    try {
      _myBooks = await _getMyBooksUseCase.execute(userId);
      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      notifyListeners();
    }
  }

  Future<Book?> createBook({
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    required String bookPath,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final book = await _createBookUseCase.execute(
        name: name,
        description: description,
        userId: userId,
        imagePath: imagePath,
        bookPath: bookPath,
      );
      _setLoading(false);
      await loadMyBooks(userId);
      notifyListeners();
      return book;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      notifyListeners();
      return null;
    }
  }

  Future<bool> deleteBook(int id, int userId) async {
    _setLoading(true);
    _clearError();

    try {
      await _deleteBookUseCase.execute(id);
      _setLoading(false);
      await loadMyBooks(userId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}