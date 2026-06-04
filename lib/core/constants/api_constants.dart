//api_constants.dart
class ApiConstants {
  static const String baseUrl = 'http://100.48.236.59:8000';

  // Auth endpoints
  static const String register = '/users/register';
  static const String login = '/users/login';

  // Books endpoints
  static const String books = '/books/';

  // Headers
  static const String contentType = 'Content-Type';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';

  // File upload
  static const String multipartFormData = 'multipart/form-data';

  // Helper methods para URLs de archivos
  static String getImageUrl(String imageUrl) {
    if (imageUrl.isEmpty) return '';
    if (imageUrl.startsWith('http')) return imageUrl;
    // CORREGIDO: Asegurar que la URL empiece con /
    final cleanUrl = imageUrl.startsWith('/') ? imageUrl : '/$imageUrl';
    return '$baseUrl$cleanUrl';
  }

  static String getBookUrl(String bookUrl) {
    if (bookUrl.isEmpty) return '';
    if (bookUrl.startsWith('http')) return bookUrl;
    // CORREGIDO: Asegurar que la URL empiece con /
    final cleanUrl = bookUrl.startsWith('/') ? bookUrl : '/$bookUrl';
    return '$baseUrl$cleanUrl';
  }
}