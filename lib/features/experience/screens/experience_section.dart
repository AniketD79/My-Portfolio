import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../data/experience_data.dart';
import 'widgets/experience_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.experienceEyebrow,
            title: MyTexts.experienceTitle,
          ),
          for (final exp in ExperienceData.experiences)
            Padding(
              padding: const EdgeInsets.only(bottom: ASizes.lg),
              child: FadeInOnScroll(child: ExperienceCard(experience: exp)),
            ),
        ],
      ),
    );
  }
}
