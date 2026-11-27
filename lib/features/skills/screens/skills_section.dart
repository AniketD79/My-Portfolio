import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/chips/level_badge.dart';
import '../../../commons/widgets/layout/responsive_grid.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../data/skills_data.dart';
import 'widgets/skill_category_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = SkillsData.categories;
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.skillsEyebrow,
            title: MyTexts.skillsTitle,
            subtitle: MyTexts.skillsSubtitle,
          ),
          // Legend
          const Wrap(
            spacing: ASizes.sm,
            runSpacing: ASizes.sm,
            children: [
              LevelBadge(SkillLevel.professional),
              LevelBadge(SkillLevel.expanding),
              LevelBadge(SkillLevel.exploring),
            ],
          ),
          const SizedBox(height: ASizes.xl),
          ResponsiveGrid(
            children: [
              for (var i = 0; i < categories.length; i++)
                FadeInOnScroll(
                  delay: Duration(milliseconds: 80 * (i % 3)),
                  child: SkillCategoryCard(category: categories[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
