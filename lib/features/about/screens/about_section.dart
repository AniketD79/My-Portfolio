import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/cards/app_card.dart';
import '../../../commons/widgets/images/profile_avatar.dart';
import '../../../commons/widgets/layout/responsive_grid.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/misc/info_tile.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../data/about_data.dart';
import 'widgets/stat_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = context.isDesktop;

    final story = FadeInOnScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final p in AboutData.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: ASizes.md),
              child: Text(p, style: context.text.bodyLarge),
            ),
          const SizedBox(height: ASizes.md),
          ResponsiveGrid(
            mobileColumns: 2,
            tabletColumns: 4,
            desktopColumns: 2,
            spacing: ASizes.md,
            runSpacing: ASizes.md,
            children: [for (final s in AboutData.stats) StatCard(stat: s)],
          ),
        ],
      ),
    );

    final profileCard = FadeInOnScroll(
      delay: const Duration(milliseconds: 150),
      child: AppCard(
        hoverable: false,
        padding: const EdgeInsets.all(ASizes.xl - 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const ProfileAvatar(size: 84),
                const SizedBox(width: ASizes.md + 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(MyTexts.fullName, style: context.text.titleLarge),
                      const SizedBox(height: 4),
                      Text(MyTexts.role, style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: ASizes.lg),
            Divider(color: context.appColors.border),
            const SizedBox(height: ASizes.lg),
            for (final h in AboutData.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: ASizes.md + 2),
                child: InfoTile(
                  icon: h.icon,
                  label: h.label,
                  value: h.value,
                  color: h.color,
                ),
              ),
          ],
        ),
      ),
    );

    return SectionWrapper(
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.aboutEyebrow,
            title: MyTexts.aboutTitle,
          ),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: story),
                const SizedBox(width: ASizes.xxl),
                Expanded(flex: 5, child: profileCard),
              ],
            )
          else ...[
            story,
            const SizedBox(height: ASizes.xl),
            profileCard,
          ],
        ],
      ),
    );
  }
}
