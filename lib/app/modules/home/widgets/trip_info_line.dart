import 'package:flutter/material.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

class TripInfoLine extends StatelessWidget {
  const TripInfoLine({
    super.key,
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.lightText,
            ),
          ),
        ),
      ],
    );
  }
}
