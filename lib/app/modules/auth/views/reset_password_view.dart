import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../widgets/widgets.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreenShell(
      assetPath: 'assets/reset 1.svg',
      topTitle: 'Reset',
      title: 'Reset Your Password',
      description: 'Now you can reset your old password',
      child: Column(
        children: [
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Enter a new password',
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Confirm new password',
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Get.offAllNamed(Routes.LOGIN),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
