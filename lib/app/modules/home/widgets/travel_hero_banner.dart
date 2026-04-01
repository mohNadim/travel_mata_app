import 'package:flutter/material.dart';

import 'layered_mountain.dart';

class TravelHeroBanner extends StatelessWidget {
  const TravelHeroBanner({super.key, this.compact = false, this.title});

  final bool compact;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final double height = compact ? 120 : 148;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFC68A58),
            Color(0xFF90543C),
            Color(0xFF4A231E),
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            const Positioned(
              top: -22,
              left: -18,
              right: -18,
              child: LayeredMountain(
                colors: [
                  Color(0xFFF1CCA1),
                  Color(0xFFDBA86D),
                  Color(0xFFB66B49),
                ],
                heights: [60, 76, 88],
              ),
            ),
            const Positioned(
              left: -10,
              right: -10,
              bottom: 18,
              child: LayeredMountain(
                colors: [
                  Color(0xFF7D392A),
                  Color(0xFF5B261B),
                  Color(0xFF35110D),
                ],
                heights: [54, 68, 82],
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              top: compact ? 16 : 34,
              child: Column(
                children: [
                  Text(
                    title ?? 'JOURNEY AWAITS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      fontSize: compact ? 16 : 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'TRIP AGENCY',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                      fontSize: compact ? 8 : 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
