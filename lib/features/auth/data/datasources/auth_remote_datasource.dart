//auth_remote_datasource.dart
import 'dart:convert';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/http_service.dart';
import '../models/auth_response_model.dart';

class AuthRemoteDatasource {
  final HttpService _httpService;

  AuthRemoteDatasource(this._httpService);

  Future<AuthResponseModel> login(String email, String password) async {
    final response = await _httpService.post(
      ApiConstants.login,
      body: {
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return AuthResponseModel.fromJson(data);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al iniciar sesión');
    }
  }

  Future<AuthResponseModel> register(String name, String lastname, String email, String password) async {
    final response = await _httpService.post(
      ApiConstants.register,
      body: {
        'name': name,
        'lastname': lastname,
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return AuthResponseModel.fromJson(data);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al registrar usuario');
    }
  }
}