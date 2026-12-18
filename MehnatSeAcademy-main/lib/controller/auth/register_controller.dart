import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/pages/HomePage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/ApiResponse.dart';
import '../../models/auth/LoginResponse.dart';
import '../../models/auth/RegisterUser.dart';
import '../../models/auth/register_response.dart';
import '../../repositories/auth/auth_repository.dart';

class RegisterController extends GetxController {
  final AuthRepository repository;
BuildContext? context = Get.context;
  RegisterController({required this.repository});

  final isLoading = false.obs;
  final islogin = false.obs;

  Future<void> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      final ApiResponse<RegisterResponse> response = await repository.register(
        name: name,
        email: email,
        mobile: mobile,
        password: password,
      );

      if (response.isSuccess) {
        final RegisterResponse? registerData = response.data;

        final RegisterUser? user = registerData?.user;

        Get.snackbar("Success", response.message);

        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
      } else {
        Get.snackbar("Error", response.message);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (islogin.value) return;

    try {
      islogin.value = true;

      final ApiResponse<LoginResponse> response =
      await repository.login(
        password: password,
        login: email,
      );

      if (response.isSuccess) {
        final LoginResponse? loginData = response.data;

        final RegisterUser? user = loginData?.user;

        if (user == null) {
          Get.snackbar(
            "Error",
            "User data not found",
          );
          return;
        }


        final prefs = await SharedPreferences.getInstance();

        await prefs.setString(
          "token",
          loginData?.token ?? "",
        );

        await prefs.setString(
          "user_id",
          user.id.toString(),
        );

        await prefs.setString(
          "user_name",
          user.name ?? "",
        );

        await prefs.setString(
          "user_email",
          user.email ?? "",
        );

        await prefs.setString(
          "user_mobile",
          user.mobile ?? "",
        );

        // ==========================================
        // DEBUG
        // ==========================================

        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */

        Get.snackbar(
          "Success",
          response.message,
        );


        if (!context!.mounted) return;

        Navigator.pushAndRemoveUntil(
          context!,
          MaterialPageRoute(builder: (context) => const HomePage()),
              (Route<dynamic> route) => false, // Clears the entire stack
        );

      } else {
        Get.snackbar(
          "Error",
          response.message,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong",
      );
      /* diagnostic logging removed for security */
    } finally {
      islogin.value = false;
    }
  }

}
