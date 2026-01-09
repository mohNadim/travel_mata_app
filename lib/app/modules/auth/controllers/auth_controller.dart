import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/services/app_notifier.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/data/model/auth/login_model.dart';
import 'package:travel_mate_app/app/data/model/auth/sign_up_model.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';
import 'package:travel_mate_app/app/services/auth/login_services.dart';
import 'package:travel_mate_app/app/services/auth/sign_up_services.dart';

class AuthController extends GetxController {
  // controllers for simple form fields
  late TextEditingController usernameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final RxBool isLoading = false.obs;

  // service instances
  final LoginServices _loginSvc = LoginServices();
  final SignUpServices _signUpSvc = SignUpServices();

  @override
  void onInit() {
    usernameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void _clearFields() {
    usernameController.clear();
    phoneController.clear();
    emailController.clear();
    passwordController.clear();
  }

  Future<void> login() async {
    isLoading.value = true;
    try {
      final model = LoginModel(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final resp = await _loginSvc.login(model);

      final data = resp.data;
      final token = data != null && data['token'] != null
          ? data['token'].toString()
          : null;

      if (token != null && token.isNotEmpty) {
        _loginSvc.setAuthToken(token);
        _signUpSvc.setAuthToken(token);
        AppNotifier.showMessage('نجاح', 'تم تسجيل الدخول بنجاح');
        _clearFields();
      } else {
        AppNotifier.showMessage('تم', 'تم تسجيل الدخول');
      }
    } catch (err) {
      final appErr = err is AppError ? err : ErrorHandler.parse(err);
      AppNotifier.showError(appErr);
    } finally {
      isLoading.value = false;
    }
  }

  /// Register a new user using [SignUpServices]. Shows snackbar on success/error.
  Future<void> register() async {
    isLoading.value = true;
    try {
      final model = SignUpModel(
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        phone_number: phoneController.text.trim(),
        password: passwordController.text,
      );
      debugPrint(model.toString());

      final resp = await _signUpSvc.register(model);
      final data = resp.data;
      AppNotifier.showMessage(
          'نجاح',
          data != null && data['message'] != null
              ? data['message'].toString()
              : 'تم إنشاء الحساب بنجاح');
      _clearFields();
      Get.offAndToNamed(Routes.login);
    } catch (err) {
      final appErr = err is AppError ? err : ErrorHandler.parse(err);
      AppNotifier.showError(appErr);
    } finally {
      isLoading.value = false;
    }
  }
}
