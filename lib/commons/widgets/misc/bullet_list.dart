import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Vertical list of bullet points with a check-style marker.
class BulletList extends StatelessWidget {
  const BulletList({
    super.key,
    required this.items,
    this.color = MyColors.secondary,
    this.spacing = ASizes.sm + 2,
    this.style,
  });

  final List<String> items;
  final Color color;
  final double spacing;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? context.text.bodyMedium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: EdgeInsets.only(bottom: spacing),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 16,
                    color: color,
                  ),
                ),
                const SizedBox(width: ASizes.sm + 2),
                Expanded(child: Text(item, style: textStyle)),
              ],
            ),
          ),
      ],
    );
  }
}
