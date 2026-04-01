import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/core/services/app_notifier.dart';
import 'package:travel_mate_app/app/core/services/auth_session.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/data/model/auth/login_model.dart';
import 'package:travel_mate_app/app/modules/auth/widgets/widgets.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';
import 'package:travel_mate_app/app/services/auth/login_services.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailOrPhoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final LoginServices _loginServices = LoginServices();
  bool isSubmitting = false;
  String _emailOrPhone = '';
  String _password = '';

  String _normalizeInput(String value) {
    return value
        .replaceAll(RegExp(r'[\u200B-\u200D\uFEFF]'), '')
        .trim();
  }

  @override
  void dispose() {
    emailOrPhoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    final emailOrPhone = _normalizeInput(
      _emailOrPhone.isNotEmpty ? _emailOrPhone : emailOrPhoneController.text,
    );
    final password = _normalizeInput(
      _password.isNotEmpty ? _password : passwordController.text,
    );

    if (emailOrPhone.isEmpty && password.isEmpty) {
      AppNotifier.showError(
        const AppError(message: 'يرجى إدخال رقم الهاتف أو البريد وكلمة المرور.'),
      );
      return;
    }

    if (emailOrPhone.isEmpty) {
      AppNotifier.showError(
        const AppError(message: 'يرجى إدخال رقم الهاتف أو البريد الإلكتروني.'),
      );
      return;
    }

    if (password.isEmpty) {
      AppNotifier.showError(
        const AppError(message: 'يرجى إدخال كلمة المرور.'),
      );
      return;
    }

    setState(() => isSubmitting = true);

    try {
      final response = await _loginServices.login(
        LoginModel(
          emailOrPhone: emailOrPhone,
          password: password,
        ),
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final token = (data['token'] ?? '').toString();
        final user = data['user'] is Map
            ? Map<String, dynamic>.from(data['user'] as Map)
            : null;

        if (token.isNotEmpty) {
          AuthSession.saveSession(authToken: token, currentUser: user);
          _loginServices.setAuthToken(token);
        }
      }

      if (!mounted) return;
      Get.offAllNamed(Routes.HOME);
    } catch (error) {
      AppNotifier.showError(
        error is AppError ? error : AppError(message: error.toString()),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
              ),
              const SizedBox(height: 34),
              SizedBox(
                height: 110,
                child: SvgPicture.asset(
                  'assets/Group 998.svg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 34),
              const AuthFieldLabel('Enter your mobile number or email'),
              const SizedBox(height: 10),
              TextField(
                controller: emailOrPhoneController,
                onChanged: (value) => _emailOrPhone = value,
                decoration: const InputDecoration(
                  hintText: '1712345678 or ahmed@example.com',
                ),
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.username],
              ),
              const SizedBox(height: 18),
              const AuthFieldLabel('Enter your password'),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                onChanged: (value) => _password = value,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: '*************',
                  suffixIcon: Icon(
                    Icons.visibility_outlined,
                    color: AppColors.lightText,
                  ),
                ),
                autofillHints: const [AutofillHints.password],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isSubmitting ? null : _login,
                child: isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Login'),
              ),
              const SizedBox(height: 14),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Don’t have an account? ',
                    style: const TextStyle(
                      color: AppColors.lightText,
                      fontSize: 14,
                    ),
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: GestureDetector(
                          onTap: () => Get.toNamed(Routes.SIGN_UP),
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'or',
                  style: TextStyle(
                    color: AppColors.lightText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: () => Get.offAllNamed(Routes.HOME),
                  child: const Text('Continue as Guest'),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: TextButton(
                  onPressed: () => Get.toNamed(Routes.FORGOT),
                  child: const Text('Forgot Password?'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
