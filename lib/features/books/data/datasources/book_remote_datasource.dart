import 'dart:convert';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/http_service.dart';
import '../models/book_model.dart';

class BookRemoteDatasource {
  final HttpService _httpService;

  BookRemoteDatasource(this._httpService);

  Future<List<BookModel>> getAllBooks() async {
    final response = await _httpService.get(ApiConstants.books);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => BookModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al obtener libros');
    }
  }

  Future<List<BookModel>> getMyBooks(int userId) async {
    final response = await _httpService.get('${ApiConstants.books}user/$userId');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => BookModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al obtener tus libros');
    }
  }

  Future<BookModel> createBook({
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    required String bookPath,
  }) async {
    final fields = {
      'name': name,
      'description': description,
      'id_user': userId.toString(),
    };

    final files = <MultipartFile>[];

    files.add(MultipartFile(field: 'book', path: bookPath));

    if (imagePath != null && imagePath.isNotEmpty) {
      files.add(MultipartFile(field: 'image', path: imagePath));
    }

    final response = await _httpService.postMultipart(ApiConstants.books, fields, files);

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return BookModel.fromJson(data['book']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al crear libro');
    }
  }

  Future<void> deleteBook(int id) async {
    final response = await _httpService.delete('${ApiConstants.books}$id');

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar libro');
    }
  }

  // MÉTODO ACTUALIZAR CORREGIDO - Usando PUT en lugar de POST
  Future<BookModel> updateBook({
    required int id,
    required String name,
    required String description,
    required int userId,
    String? imagePath,
    String? bookPath,
    bool deleteImage = false,
  }) async {
    final fields = {
      'name': name,
      'description': description,
      'id_user': userId.toString(),
    };

    final files = <MultipartFile>[];

    if (imagePath != null && imagePath.isNotEmpty) {
      files.add(MultipartFile(field: 'image', path: imagePath));
    }

    if (bookPath != null && bookPath.isNotEmpty) {
      files.add(MultipartFile(field: 'book', path: bookPath));
    }

    // Usar PUT multipart en lugar de POST
    final response = await _httpService.putMultipart('${ApiConstants.books}$id', fields, files);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return BookModel.fromJson(data['book']);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al actualizar libro');
    }
  }
}