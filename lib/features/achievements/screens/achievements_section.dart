import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/cards/feature_card.dart';
import '../../../commons/widgets/layout/responsive_grid.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/text_strings.dart';
import '../data/achievements_data.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = AchievementsData.achievements;
    return SectionWrapper(
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.achievementsEyebrow,
            title: MyTexts.achievementsTitle,
          ),
          ResponsiveGrid(
            desktopColumns: 3,
            tabletColumns: 2,
            children: [
              for (var i = 0; i < items.length; i++)
                FadeInOnScroll(
                  delay: Duration(milliseconds: 80 * i),
                  child: FeatureCard(
                    icon: items[i].icon,
                    title: items[i].title,
                    description: items[i].description,
                    color: items[i].color,
                    filledIcon: true,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
