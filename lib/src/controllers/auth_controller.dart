import 'package:flutter/material.dart';
import 'package:fullecomers/src/models/login_model.dart';
import 'package:fullecomers/src/pages/home_page.dart';
import 'package:fullecomers/src/pages/login_page.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  // TextField Controllers
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // Reactive Variables
  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  UserModel? user;

  // Login Function
  Future<void> login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    // Empty Check
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Warning',
        'Please enter username and password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;

      // Call API
      user = await authService.login(username, password);

      ///sherdperfarncse
final prefs = await SharedPreferences.getInstance();

await prefs.setBool('isLogin', true);
await prefs.setString('username', user!.username ?? '');

if (user!.accessToken != null) {
  await prefs.setString('accesstoken', user!.accessToken!);
}

      // Success
      Get.off(() => HomePage(user: user!));
      Get.snackbar(
        'Login Success',
        'Wellcome your Home Page',
        backgroundColor: Colors.green,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.remove('isLogin');
  await prefs.remove('username');
  await prefs.remove('accesstoken');

  Get.offAll(() => LoginPage());
}

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
