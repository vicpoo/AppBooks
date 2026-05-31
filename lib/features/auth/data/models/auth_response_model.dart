//auth_response_model.dart
class AuthResponseModel {
  final String message;
  final String? token;
  final UserDataModel? user;

  AuthResponseModel({
    required this.message,
    this.token,
    this.user,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      message: json['message'] ?? '',
      token: json['token'],
      user: json['user'] != null ? UserDataModel.fromJson(json['user']) : null,
    );
  }
}

class UserDataModel {
  final int id;
  final String name;
  final String lastname;
  final String email;

  UserDataModel({
    required this.id,
    required this.name,
    required this.lastname,
    required this.email,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      id: json['id_user'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      lastname: json['lastname'] ?? '',
      email: json['email'] ?? '',
    );
  }
}