//auth_repository.dart
import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User> register(String name, String lastname, String email, String password);
  Future<void> logout();
  Future<bool> isLoggedIn();
}