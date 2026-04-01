import 'package:flutter/material.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({super.key, this.progress});

  final double? progress;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF8E3D8),
            Color(0xFFECC0A2),
          ],
        ),
      ),
      child: Center(
        child: CircularProgressIndicator(
          value: progress,
          strokeWidth: 2.6,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
