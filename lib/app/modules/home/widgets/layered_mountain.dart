import 'package:flutter/material.dart';

class LayeredMountain extends StatelessWidget {
  const LayeredMountain({
    super.key,
    required this.colors,
    required this.heights,
  });

  final List<Color> colors;
  final List<double> heights;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heights.reduce((a, b) => a > b ? a : b),
      child: Stack(
        alignment: Alignment.topCenter,
        children: List.generate(colors.length, (index) {
          return Positioned(
            top: index * 10,
            child: Container(
              width: 240 + (index * 50),
              height: heights[index],
              decoration: BoxDecoration(
                color: colors[index],
                borderRadius: BorderRadius.circular(80),
              ),
            ),
          );
        }),
      ),
    );
  }
}
