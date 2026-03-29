class UserModel {
  final String fullName;
  final String email;
  final String password;

  UserModel({
    required this.fullName,
    required this.email,
    required this.password,
  });

  @override
  String toString() {
    return 'UserModel(fullName: $fullName, email: $email)';
  }
}