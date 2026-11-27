import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

/// Rounded tinted square holding an icon — used on cards and list tiles.
class IconBox extends StatelessWidget {
  const IconBox({
    super.key,
    required this.icon,
    this.color = MyColors.primary,
    this.size = 52,
    this.iconSize = ASizes.iconLg - 4,
    this.filled = false,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;

  /// Solid gradient background instead of a soft tint.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: filled
            ? LinearGradient(
                colors: [color, Color.lerp(color, MyColors.accent, 0.5)!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: filled ? null : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, size: iconSize, color: filled ? MyColors.white : color),
    );
  }
}
