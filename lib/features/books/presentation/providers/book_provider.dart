//book_provider.dart
import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';
import '../../domain/usecases/create_book_usecase.dart';
import '../../domain/usecases/get_books_usecase.dart';
import '../../domain/usecases/get_my_books_usecase.dart';
import '../../domain/usecases/delete_book_usecase.dart';
import '../../domain/usecases/update_book_usecase.dart';

class BookProvider extends ChangeNotifier {
  final GetBooksUseCase _getBooksUseCase;
  final GetMyBooksUseCase _getMyBooksUseCase;
  final CreateBookUseCase _createBookUseCase;
  final DeleteBookUseCase _deleteBookUseCase;
  final UpdateBookUseCase _updateBookUseCase;

  List<Book> _books = [];
  List<Book> _myBooks = [];
  bool _isLoading = false;
  String? _error;

  BookProvider({
    required GetBooksUseCase getBooksUseCase,
    required GetMyBooksUseCase getMyBooksUseCase,
    required CreateBookUseCase createBookUseCase,
    required DeleteBookUseCase deleteBookUseCase,
    required UpdateBookUseCase updateBookUseCase,
  }) : _getBooksUseCase = getBooksUseCase,
        _getMyBooksUseCase = getMyBooksUseCase,
        _createBookUseCase = createBookUseCase,
        _deleteBookUseCase = deleteBookUseCase,
        _updateBookUseCase = updateBookUseCase;

  List<Book> get books => _books;
  List<Book> get myBooks => _myBooks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBooks() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;

    try {
      _books = await _getBooksUseCase.execute();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMyBooks(int userId) async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;

    try {
      _myBooks = await _getMyBooksUseCase.execute(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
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
    if (_isLoading) return null;

    _isLoading = true;
    _error = null;

    Book? book;
    try {
      book = await _createBookUseCase.execute(
        name: name,
        description: description,
        userId: userId,
        imagePath: imagePath,
        bookPath: bookPath,
      );
      // Recargar mis libros después de crear
      _myBooks = await _getMyBooksUseCase.execute(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return book;
  }

  Future<bool> deleteBook(int id, int userId) async {
    if (_isLoading) return false;

    _isLoading = true;
    _error = null;

    bool success = false;
    try {
      await _deleteBookUseCase.execute(id);
      // Recargar mis libros después de eliminar
      _myBooks = await _getMyBooksUseCase.execute(userId);
      success = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return success;
  }

  Future<bool> updateBook({
    required int id,
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    String? bookPath,
    bool deleteImage = false,
  }) async {
    if (_isLoading) return false;

    _isLoading = true;
    _error = null;

    bool success = false;
    try {
      await _updateBookUseCase.execute(
        id: id,
        name: name,
        description: description,
        userId: userId,
        imagePath: imagePath,
        bookPath: bookPath,
        deleteImage: deleteImage,
      );
      // Recargar mis libros después de actualizar
      _myBooks = await _getMyBooksUseCase.execute(userId);
      success = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return success;
  }
}