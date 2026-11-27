import 'package:flutter/material.dart';

import '../chips/chip_wrap.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../chips/tech_chip.dart';
import '../misc/icon_box.dart';
import 'app_card.dart';

/// Icon + title + description card with optional badge and tags.
/// Used by Achievements, Education and Learning sections.
class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.color = MyColors.primary,
    this.badge,
    this.subtitle,
    this.tags = const [],
    this.filledIcon = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String description;
  final Color color;

  /// Widget placed top-right (e.g. a LevelBadge).
  final Widget? badge;
  final List<String> tags;
  final bool filledIcon;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      accentColor: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconBox(icon: icon, color: color, filled: filledIcon),
              const Spacer(),
              ?badge,
            ],
          ),
          const SizedBox(height: ASizes.lg),
          Text(title, style: context.text.titleLarge),
          if (subtitle != null) ...[
            const SizedBox(height: ASizes.xs),
            Text(
              subtitle!,
              style: context.text.labelMedium?.copyWith(color: color),
            ),
          ],
          const SizedBox(height: ASizes.sm + 2),
          Text(description, style: context.text.bodyMedium),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: ASizes.md),
            ChipWrap(gap: 6, children: [for (final t in tags) TechChip(t)]),
          ],
        ],
      ),
    );
  }
}
