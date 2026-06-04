//http_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'token_service.dart';

class MultipartFile {
  final String field;
  final String path;

  MultipartFile({required this.field, required this.path});
}

class HttpService {
  final TokenService _tokenService;

  HttpService(this._tokenService);

  Future<http.Response> post(String path, {Map<String, String>? headers, dynamic body}) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final defaultHeaders = {
        ApiConstants.contentType: 'application/json',
        ...?headers,
      };

      final response = await http.post(url, headers: defaultHeaders, body: jsonEncode(body));
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }

  // MÉTODO PUT CORREGIDO
  Future<http.Response> put(String path, {Map<String, String>? headers, dynamic body}) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final token = await _tokenService.getToken();

      final defaultHeaders = {
        ApiConstants.contentType: 'application/json',
        if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
        ...?headers,
      };

      final response = await http.put(url, headers: defaultHeaders, body: jsonEncode(body));
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }

  // MÉTODO PUT MULTIPART CORREGIDO
  Future<http.Response> putMultipart(String path, Map<String, String> fields, List<MultipartFile> files) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final request = http.MultipartRequest('PUT', url);  // Cambiar a PUT

      request.fields.addAll(fields);

      for (var file in files) {
        request.files.add(await http.MultipartFile.fromPath(file.field, file.path));
      }

      final token = await _tokenService.getToken();
      if (token != null) {
        request.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }

  Future<http.Response> postMultipart(String path, Map<String, String> fields, List<MultipartFile> files) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final request = http.MultipartRequest('POST', url);

      request.fields.addAll(fields);

      for (var file in files) {
        request.files.add(await http.MultipartFile.fromPath(file.field, file.path));
      }

      final token = await _tokenService.getToken();
      if (token != null) {
        request.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }

  Future<http.Response> get(String path, {Map<String, String>? headers}) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final token = await _tokenService.getToken();

      final defaultHeaders = {
        ApiConstants.contentType: 'application/json',
        if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
        ...?headers,
      };

      final response = await http.get(url, headers: defaultHeaders);
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }

  Future<http.Response> delete(String path, {Map<String, String>? headers}) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}$path');
      final token = await _tokenService.getToken();

      final defaultHeaders = {
        ApiConstants.contentType: 'application/json',
        if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
        ...?headers,
      };

      final response = await http.delete(url, headers: defaultHeaders);
      return response;
    } catch (e) {
      throw Exception('Error de conexión');
    }
  }
}