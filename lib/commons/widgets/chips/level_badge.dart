import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Pill showing how a skill/learning track is used (Professional, Exploring…).
class LevelBadge extends StatelessWidget {
  const LevelBadge(this.level, {super.key});

  final SkillLevel level;

  static Color colorFor(SkillLevel level) => switch (level) {
    SkillLevel.professional => MyColors.levelProfessional,
    SkillLevel.expanding => MyColors.levelExpanding,
    SkillLevel.exploring => MyColors.levelExploring,
    SkillLevel.planned => MyColors.accent,
  };

  @override
  Widget build(BuildContext context) {
    final color = colorFor(level);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(ASizes.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            level.label,
            style: context.text.labelSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
