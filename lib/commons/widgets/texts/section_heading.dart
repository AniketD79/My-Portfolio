import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Eyebrow + title + optional subtitle used at the top of every section.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.centered = false,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final align = centered ? TextAlign.center : TextAlign.start;
    final titleStyle = context.responsive(
      mobile: context.text.headlineMedium,
      desktop: context.text.headlineLarge,
    );

    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 3,
              decoration: BoxDecoration(
                gradient: MyColors.brandGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: ASizes.sm + 2),
            Text(
              eyebrow.toUpperCase(),
              style: context.text.labelLarge?.copyWith(color: MyColors.primary),
            ),
          ],
        ),
        const SizedBox(height: ASizes.md),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Text(title, style: titleStyle, textAlign: align),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: ASizes.md),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              subtitle!,
              style: context.text.bodyLarge,
              textAlign: align,
            ),
          ),
        ],
        const SizedBox(height: ASizes.xxl),
      ],
    );
  }
}
