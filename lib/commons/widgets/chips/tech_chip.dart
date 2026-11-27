import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Small rounded label for a technology / tag.
class TechChip extends StatelessWidget {
  const TechChip(this.label, {super.key, this.icon, this.color});

  final String label;
  final IconData? icon;

  /// Optional tint. Defaults to a neutral chip.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tint = color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: tint?.withValues(alpha: 0.1) ?? colors.background,
        borderRadius: BorderRadius.circular(ASizes.radiusPill),
        border: Border.all(
          color: tint?.withValues(alpha: 0.35) ?? colors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: tint ?? colors.textSecondary),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: context.text.labelMedium?.copyWith(
              color: tint ?? colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
