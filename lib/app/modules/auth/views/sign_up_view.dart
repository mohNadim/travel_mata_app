import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/modules/auth/widgets/widgets.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon:
                        const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                  ),
                  const Expanded(
                    child: Text(
                      'Sign Up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 110,
                child: SvgPicture.asset(
                  'assets/Group 998.svg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 30),
              const AuthFieldLabel('Enter your Name'),
              const SizedBox(height: 10),
              const TextField(
                decoration: InputDecoration(hintText: 'Omar'),
              ),
              const SizedBox(height: 16),
              const AuthFieldLabel('Enter your mobile number'),
              const SizedBox(height: 10),
              const TextField(
                decoration: InputDecoration(hintText: '1712345678'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              const AuthFieldLabel('Enter your password'),
              const SizedBox(height: 10),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '*************',
                  suffixIcon: Icon(
                    Icons.visibility_outlined,
                    color: AppColors.lightText,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const AuthFieldLabel('Confirm your password'),
              const SizedBox(height: 10),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '*************',
                  suffixIcon: Icon(
                    Icons.visibility_outlined,
                    color: AppColors.lightText,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.OTP, arguments: 'signup'),
                child: const Text('Send OTP Code'),
              ),
              const SizedBox(height: 14),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Already have an account? ',
                    style: const TextStyle(
                      color: AppColors.lightText,
                      fontSize: 14,
                    ),
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: GestureDetector(
                          onTap: () => Get.offNamed(Routes.LOGIN),
                          child: const Text(
                            'Sign In',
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
            ],
          ),
        ),
      ),
    );
  }
}
