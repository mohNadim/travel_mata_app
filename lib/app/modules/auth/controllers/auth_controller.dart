import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {

  late TextEditingController emailController;
  late TextEditingController passwordController;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();

    emailController.dispose();
    passwordController.dispose();
  }
}
