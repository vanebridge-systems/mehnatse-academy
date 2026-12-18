
import 'package:mehnatse_product/models/ApiResponse.dart';
import 'package:mehnatse_product/models/auth/register_response.dart';
import 'package:mehnatse_product/network/ApiConfig.dart';

import '../../models/auth/LoginResponse.dart';
import '../../network/api_client.dart';



class AuthRepository {

  Future<ApiResponse<RegisterResponse>> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) {

    return ApiClient.post<RegisterResponse>(
     ApiConfig.register,
      body: {
        "name": name,
        "email": email,
        "mobile": mobile,
        "password": password,
      },

      fromJson: (json) {
        return RegisterResponse.fromJson(json);
      },
    );
  }
  Future<ApiResponse<LoginResponse>> login({
    required String login,
    required String password,
  }) async {
    return ApiClient.post<LoginResponse>(
      ApiConfig.login,
      body: {
        "identifier": login,
        "password": password,
      },

      fromJson: (json) {
        return LoginResponse.fromJson(json);
      },
    );

  }
}