import 'package:flutter/material.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

class PaymentSuccessDialog extends StatelessWidget {
  const PaymentSuccessDialog({
    super.key,
    required this.onHomeTap,
  });

  final VoidCallback onHomeTap;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 34),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 82,
              height: 82,
              decoration: const BoxDecoration(
                color: Color(0xFF58C77B),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 46,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Payment Successful',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'you can check your order in your orders\npage',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.lightText,
                height: 1.5,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: onHomeTap,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Home Page'),
            ),
          ],
        ),
      ),
    );
  }
}
