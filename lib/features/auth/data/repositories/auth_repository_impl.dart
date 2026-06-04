//auth_repository_impl.dart
import '../../../../core/services/token_service.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;
  final TokenService _tokenService;

  AuthRepositoryImpl(this._remoteDatasource, this._tokenService);

  @override
  Future<User> login(String email, String password) async {
    try {
      final response = await _remoteDatasource.login(email, password);

      if (response.token != null && response.user != null) {
        await _tokenService.saveToken(response.token!);
        await _tokenService.saveUserInfo(
          userId: response.user!.id,
          email: response.user!.email,
          name: response.user!.name,
          lastname: response.user!.lastname,
        );

        return User(
          id: response.user!.id,
          name: response.user!.name,
          lastname: response.user!.lastname,
          email: response.user!.email,
        );
      }
      throw Exception('Credenciales inválidas');
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('Connection refused') ||
          e.toString().contains('Network')) {
        throw Exception('Error de conexión');
      }
      throw Exception('Credenciales inválidas');
    }
  }

  @override
  Future<User> register(String name, String lastname, String email, String password) async {
    try {
      final response = await _remoteDatasource.register(name, lastname, email, password);

      if (response.user != null) {
        return User(
          id: response.user!.id,
          name: response.user!.name,
          lastname: response.user!.lastname,
          email: response.user!.email,
        );
      }
      throw Exception('Error al registrar');
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('Connection refused') ||
          e.toString().contains('Network')) {
        throw Exception('Error de conexión');
      }
      throw Exception('Error al registrar');
    }
  }

  @override
  Future<void> logout() async {
    await _tokenService.clear();
  }

  @override
  Future<bool> isLoggedIn() async {
    return await _tokenService.isLoggedIn();
  }
}