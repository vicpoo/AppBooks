//user.dart
class User {
  final int id;
  final String name;
  final String lastname;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.lastname,
    required this.email,
  });

  String get fullName => '$name $lastname';
}