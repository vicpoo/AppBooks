//register_usecase.dart
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<User> execute(String name, String lastname, String email, String password) async {
    if (name.isEmpty || lastname.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('Todos los campos son requeridos');
    }
    if (password.length < 6) {
      throw Exception('La contraseña debe tener al menos 6 caracteres');
    }
    return await _repository.register(name, lastname, email, password);
  }
}