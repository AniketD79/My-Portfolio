import 'package:flutter/material.dart';

import '../../../commons/widgets/chips/chip_wrap.dart';
import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/cards/app_card.dart';
import '../../../commons/widgets/chips/tech_chip.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/misc/icon_box.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../data/education_data.dart';
import '../models/education_model.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.educationEyebrow,
            title: MyTexts.educationTitle,
          ),
          for (final e in EducationData.education)
            FadeInOnScroll(child: _EducationCard(education: e)),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard({required this.education});

  final EducationModel education;

  @override
  Widget build(BuildContext context) {
    final e = education;
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(e.degree, style: context.text.headlineSmall),
        const SizedBox(height: ASizes.xs),
        Text(
          e.university,
          style: context.text.titleMedium?.copyWith(color: MyColors.primary),
        ),
        const SizedBox(height: ASizes.xs),
        Text(e.institution, style: context.text.bodyMedium),
        const SizedBox(height: ASizes.md),
        ChipWrap(
          children: [
            TechChip(
              e.score,
              icon: Icons.grade_rounded,
              color: MyColors.warning,
            ),
            if (e.period != null)
              TechChip(e.period!, icon: Icons.calendar_month_rounded),
          ],
        ),
      ],
    );

    return AppCard(
      padding: EdgeInsets.all(
        context.responsive(mobile: ASizes.lg, desktop: ASizes.xl),
      ),
      child: context.isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconBox(
                  icon: Icons.school_rounded,
                  filled: true,
                  size: 60,
                ),
                const SizedBox(height: ASizes.lg),
                details,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconBox(
                  icon: Icons.school_rounded,
                  filled: true,
                  size: 64,
                  iconSize: 30,
                ),
                const SizedBox(width: ASizes.lg),
                Expanded(child: details),
              ],
            ),
    );
  }
}
