class RegisterUser {
  final int id;
  final String name;
  final String email;
  final String mobile;

  RegisterUser({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
  });

  factory RegisterUser.fromJson(
      Map<String, dynamic> json,
      ) {
    return RegisterUser(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
    );
  }
}