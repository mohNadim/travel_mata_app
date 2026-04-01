import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../widgets/widgets.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreenShell(
      assetPath: 'assets/Forgot 1.svg',
      topTitle: 'Forgot',
      title: 'Forgot Password?',
      description:
          'Don’t worry! it happens. Please enter your phone number associated with your account.',
      child: Column(
        children: [
          const TextField(
            decoration: InputDecoration(
              labelText: 'Enter your mobile number',
              hintText: '09XXXXXXXX',
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Get.toNamed(Routes.OTP, arguments: 'reset'),
            child: const Text('Send OTP Code'),
          ),
        ],
      ),
    );
  }
}
