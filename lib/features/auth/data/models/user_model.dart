//user_model.dart
import '../../domain/entities/user.dart';

class UserModel {
  final int id;
  final String name;
  final String lastname;
  final String email;
  final String? password;
  final String? createdAt;
  final String? updatedAt;

  UserModel({
    required this.id,
    required this.name,
    required this.lastname,
    required this.email,
    this.password,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id_user'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      lastname: json['lastname'] ?? '',
      email: json['email'] ?? '',
      password: json['password'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'lastname': lastname,
      'email': email,
      if (password != null) 'password': password,
    };
  }

  User toEntity() {
    return User(
      id: id,
      name: name,
      lastname: lastname,
      email: email,
    );
  }
}