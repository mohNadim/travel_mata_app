import 'package:flutter/material.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    required this.leadingIcon,
  });

  final String label;
  final String value;
  final IconData leadingIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          leadingIcon,
          size: 18,
          color: AppColors.primary,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.lightText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Text(' :', style: TextStyle(color: AppColors.lightText)),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFFD7A520),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
