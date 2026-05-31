//http_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'token_service.dart';

class HttpService {
  final TokenService _tokenService;

  HttpService(this._tokenService);

  Future<http.Response> post(String path, {Map<String, String>? headers, dynamic body}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$path');
    final defaultHeaders = {
      ApiConstants.contentType: 'application/json',
      ...?headers,
    };

    final response = await http.post(url, headers: defaultHeaders, body: jsonEncode(body));
    return response;
  }

  Future<http.Response> postMultipart(String path, Map<String, String> fields, List<MultipartFile> files) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$path');
    final request = http.MultipartRequest('POST', url);

    // Add fields
    request.fields.addAll(fields);

    // Add files
    for (var file in files) {
      request.files.add(await http.MultipartFile.fromPath(file.field, file.path));
    }

    // Add auth token if available
    final token = await _tokenService.getToken();
    if (token != null) {
      request.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return response;
  }

  Future<http.Response> get(String path, {Map<String, String>? headers}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$path');
    final token = await _tokenService.getToken();

    final defaultHeaders = {
      ApiConstants.contentType: 'application/json',
      if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
      ...?headers,
    };

    final response = await http.get(url, headers: defaultHeaders);
    return response;
  }

  Future<http.Response> put(String path, {Map<String, String>? headers, dynamic body}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$path');
    final token = await _tokenService.getToken();

    final defaultHeaders = {
      ApiConstants.contentType: 'application/json',
      if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
      ...?headers,
    };

    final response = await http.put(url, headers: defaultHeaders, body: jsonEncode(body));
    return response;
  }

  Future<http.Response> delete(String path, {Map<String, String>? headers}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$path');
    final token = await _tokenService.getToken();

    final defaultHeaders = {
      ApiConstants.contentType: 'application/json',
      if (token != null) ApiConstants.authorization: '${ApiConstants.bearer} $token',
      ...?headers,
    };

    final response = await http.delete(url, headers: defaultHeaders);
    return response;
  }
}

class MultipartFile {
  final String field;
  final String path;

  MultipartFile({required this.field, required this.path});
}