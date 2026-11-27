import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/cards/feature_card.dart';
import '../../../commons/widgets/chips/level_badge.dart';
import '../../../commons/widgets/layout/responsive_grid.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/text_strings.dart';
import '../data/learning_data.dart';

class LearningSection extends StatelessWidget {
  const LearningSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tracks = LearningData.tracks;
    return SectionWrapper(
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.learningEyebrow,
            title: MyTexts.learningTitle,
            subtitle: MyTexts.learningSubtitle,
          ),
          ResponsiveGrid(
            children: [
              for (var i = 0; i < tracks.length; i++)
                FadeInOnScroll(
                  delay: Duration(milliseconds: 80 * i),
                  child: FeatureCard(
                    icon: tracks[i].icon,
                    title: tracks[i].title,
                    description: tracks[i].description,
                    color: tracks[i].color,
                    badge: LevelBadge(tracks[i].level),
                    tags: tracks[i].topics,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
