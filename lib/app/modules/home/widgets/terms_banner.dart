import 'package:flutter/material.dart';

class TermsBanner extends StatelessWidget {
  const TermsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -12,
          left: -10,
          right: -10,
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: const Color(0xFFE7BE8F),
              borderRadius: BorderRadius.circular(80),
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          left: -10,
          right: -10,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF6A2A1D),
              borderRadius: BorderRadius.circular(80),
            ),
          ),
        ),
      ],
    );
  }
}
