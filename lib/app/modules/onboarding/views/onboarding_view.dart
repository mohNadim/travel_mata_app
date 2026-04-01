import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../widgets/widgets.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final List<OnboardingSlideModel> _slides = const [
    OnboardingSlideModel(
      assetPath: 'assets/onboarding_one_pic.svg',
      title: 'Explore The World With\nTourPlace',
      description:
          'Lorem ipsum dolor sit amet consectetur. Mi ultricies ultrices fermentum a. Duis neque lectus pharetra ac sed lorem.',
    ),
    OnboardingSlideModel(
      assetPath: 'assets/onboarding_two.svg',
      title: 'Make Memories That Last\na Lifetime',
      description:
          'Lorem ipsum dolor sit amet consectetur. Mi ultricies ultrices fermentum a. Duis neque lectus pharetra ac sed lorem.',
    ),
    OnboardingSlideModel(
      assetPath: 'assets/onboarding_three.svg',
      title: 'Plan Your Dream Trip\nWith Tourplace',
      description:
          'Lorem ipsum dolor sit amet consectetur. Mi ultricies ultrices fermentum a. Duis neque lectus pharetra ac sed lorem.',
    ),
  ];

  int _currentIndex = 0;

  void _skip() {
    Get.offAllNamed(Routes.LOGIN);
  }

  void _next() {
    if (_currentIndex == _slides.length - 1) {
      _skip();
      return;
    }
    setState(() => _currentIndex++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: OnboardingCard(
        slide: _slides[_currentIndex],
        currentIndex: _currentIndex,
        total: _slides.length,
        onNext: _next,
        onSkip: _skip,
      ),
    );
  }
}
