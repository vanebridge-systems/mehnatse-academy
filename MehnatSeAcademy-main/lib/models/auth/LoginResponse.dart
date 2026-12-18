import 'package:mehnatse_product/models/auth/RegisterUser.dart';

class LoginResponse {

  final String token;
  final RegisterUser user;

  LoginResponse({
    required this.token,
    required this.user,
  });

  factory LoginResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return LoginResponse(
      token: json["token"] ?? "",
      user: RegisterUser.fromJson(
        json["user"],
      ),
    );
  }
}


