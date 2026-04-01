import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

import '../widgets/terms_banner.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    const sections = [
      (
        '1. User Agreement',
        'This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.'
      ),
      (
        '2. Payment Terms',
        'This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.'
      ),
      (
        '3. Service Provider Obligations',
        'This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.'
      ),
      (
        '4. User Responsibilities',
        'This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.'
      ),
      (
        '5. Payment Terms',
        'This agreement defines the terms under which users can access and use the app. It includes rules about account creation, appropriate use of the platform, and the rights and responsibilities of both the user and the service provider.'
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F1F0),
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(18, 8, 18, 0),
                  child: SizedBox(
                    height: 118,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(26)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFC68A58),
                            Color(0xFF90543C),
                            Color(0xFF4A231E),
                          ],
                        ),
                      ),
                      child: TermsBanner(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 22, 30, 0),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: Get.back,
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Term and condition',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 38),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: sections
                      .map(
                        (section) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.$1,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                section.$2,
                                style: const TextStyle(
                                  color: AppColors.text,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
