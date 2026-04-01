import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../widgets/widgets.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = Get.arguments == 'signup' ? 'signup' : 'reset';
    final isSignup = mode == 'signup';

    return AuthScreenShell(
      assetPath: 'assets/otp.svg',
      topTitle: 'Verify',
      title: 'Enter OTP',
      description: isSignup
          ? 'An 4 digit OTP has been sent to\n+8801712345678'
          : 'Enter the verification code we just sent to your mobile number to continue.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const OtpInputBoxes(),
          const SizedBox(height: 18),
          const Align(
            alignment: Alignment.center,
            child: Text(
              'Resend code in 00:30',
              style: TextStyle(
                color: AppColors.lightText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Get.toNamed(
              isSignup ? Routes.SUCCESS : Routes.RESET_PASSWORD,
            ),
            child: const Text('Verify'),
          ),
        ],
      ),
    );
  }
}
