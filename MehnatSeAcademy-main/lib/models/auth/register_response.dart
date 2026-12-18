import 'package:mehnatse_product/models/auth/RegisterUser.dart';

class RegisterResponse {
  final bool success;
  final String message;
  final RegisterUser? user;

  RegisterResponse({
    required this.success,
    required this.message,
    this.user,
  });

  factory RegisterResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return RegisterResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      user: json['user'] != null
          ? RegisterUser.fromJson(json['user'])
          : null,
    );
  }
}

