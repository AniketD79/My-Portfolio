import 'package:flutter/material.dart';

import '../../../../commons/widgets/chips/chip_wrap.dart';
import '../../../../commons/widgets/cards/app_card.dart';
import '../../../../commons/widgets/chips/level_badge.dart';
import '../../../../commons/widgets/chips/tech_chip.dart';
import '../../../../commons/widgets/misc/icon_box.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/skill_category_model.dart';

class SkillCategoryCard extends StatelessWidget {
  const SkillCategoryCard({super.key, required this.category});

  final SkillCategoryModel category;

  @override
  Widget build(BuildContext context) {
    final c = category;
    return AppCard(
      accentColor: c.color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconBox(icon: c.icon, color: c.color),
              const SizedBox(width: ASizes.md),
              Expanded(child: Text(c.title, style: context.text.titleLarge)),
            ],
          ),
          const SizedBox(height: ASizes.lg),
          ChipWrap(
            children: [
              for (final s in c.skills)
                TechChip(
                  s.name,
                  // Non-professional skills are tinted with their level colour.
                  color: s.level == SkillLevel.professional
                      ? null
                      : LevelBadge.colorFor(s.level),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
