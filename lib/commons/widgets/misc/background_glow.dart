import 'package:flutter/material.dart';

/// Soft blurred colour blob for decorative backgrounds.
class BackgroundGlow extends StatelessWidget {
  const BackgroundGlow({super.key, required this.color, this.size = 420});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}
