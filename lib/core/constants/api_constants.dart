//api_constants.dart
class ApiConstants {
  static const String baseUrl = 'http://100.48.236.59:8000';

  static const String register = '/users/register';
  static const String login = '/users/login';

  static const String books = '/books/';

  static const String contentType = 'Content-Type';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';

  static const String multipartFormData = 'multipart/form-data';

  static String getImageUrl(String imageUrl) {
    if (imageUrl.isEmpty) return '';
    if (imageUrl.startsWith('http')) return imageUrl;
    final cleanUrl = imageUrl.startsWith('/') ? imageUrl : '/$imageUrl';
    return '$baseUrl$cleanUrl';
  }

  static String getBookUrl(String bookUrl) {
    if (bookUrl.isEmpty) return '';
    if (bookUrl.startsWith('http')) return bookUrl;
    final cleanUrl = bookUrl.startsWith('/') ? bookUrl : '/$bookUrl';
    return '$baseUrl$cleanUrl';
  }
}