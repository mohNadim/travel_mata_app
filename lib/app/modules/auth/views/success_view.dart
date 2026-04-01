import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 36),
          child: Column(
            children: [
              const Spacer(flex: 2),
              SizedBox(
                height: 90,
                child: SvgPicture.asset(
                  'assets/Simplification.svg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'You’re all set!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
              const Spacer(flex: 3),
              ElevatedButton(
                onPressed: () => Get.offAllNamed(Routes.HOME),
                child: const Text('Let’s Begin'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
