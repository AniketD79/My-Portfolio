import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';
import 'hover_builder.dart';
import 'icon_box.dart';

/// Icon + small label + value. Used for profile highlights & contact details.
class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.color = MyColors.primary,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: onTap != null ? SystemMouseCursors.click : null,
      builder: (context, hovered) => GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            IconBox(icon: icon, color: color, size: 46, iconSize: 22),
            const SizedBox(width: ASizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: context.text.bodySmall),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: context.text.titleSmall?.copyWith(
                      color: hovered && onTap != null ? color : null,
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
