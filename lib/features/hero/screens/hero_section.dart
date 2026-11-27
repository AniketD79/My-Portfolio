import 'package:flutter/material.dart';

import '../../../commons/widgets/chips/chip_wrap.dart';
import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/buttons/app_button.dart';
import '../../../commons/widgets/buttons/social_links_row.dart';
import '../../../commons/widgets/chips/tech_chip.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/misc/background_glow.dart';
import '../../../commons/widgets/texts/gradient_text.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../../../utils/helpers/url_helper.dart';
import '../../home/controller/navigation_controller.dart';
import '../data/hero_data.dart';
import 'widgets/hero_visual.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = context.screenWidth >= ASizes.tabletBreakpoint;

    return Stack(
      children: [
        Positioned(
          top: -160,
          right: -120,
          child: BackgroundGlow(
            color: MyColors.primary.withValues(alpha: 0.18),
            size: 560,
          ),
        ),
        Positioned(
          bottom: -200,
          left: -160,
          child: BackgroundGlow(
            color: MyColors.secondary.withValues(alpha: 0.12),
            size: 520,
          ),
        ),
        SectionWrapper(
          verticalPadding: 0,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: isWide ? (context.screenHeight).clamp(640, 900) : 0,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                top: ASizes.navBarHeight + (isWide ? ASizes.xl : ASizes.xxl),
                bottom: ASizes.xxl,
              ),
              child: isWide
                  ? Row(
                      children: [
                        const Expanded(flex: 6, child: _HeroContent()),
                        const SizedBox(width: ASizes.xxl),
                        Expanded(
                          flex: 5,
                          child: FadeInOnScroll(
                            delay: const Duration(milliseconds: 250),
                            child: LayoutBuilder(
                              builder: (_, c) =>
                                  HeroVisual(size: c.maxWidth.clamp(320, 500)),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const _HeroContent(),
                        const SizedBox(height: ASizes.xxl),
                        LayoutBuilder(
                          builder: (_, c) => HeroVisual(
                            size: (c.maxWidth * 0.85).clamp(260, 440),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent();

  @override
  Widget build(BuildContext context) {
    final nav = NavigationController.instance;
    final nameStyle = context.responsive(
      mobile: context.text.displaySmall,
      tablet: context.text.displayMedium,
      desktop: context.text.displayLarge,
    );

    return FadeInOnScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AvailabilityPill(),
          const SizedBox(height: ASizes.lg),
          Text(
            "Hi, I'm",
            style: context.text.headlineSmall?.copyWith(
              color: context.appColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: ASizes.sm),
          GradientText(MyTexts.fullName, style: nameStyle),
          const SizedBox(height: ASizes.md),
          Text(
            MyTexts.role,
            style: context.responsive(
              mobile: context.text.headlineSmall,
              desktop: context.text.headlineMedium,
            ),
          ),
          const SizedBox(height: ASizes.xs),
          Text(
            MyTexts.tagline,
            style: context.text.titleMedium?.copyWith(
              color: context.appColors.textSecondary,
            ),
          ),
          const SizedBox(height: ASizes.lg),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: Text(MyTexts.heroIntro, style: context.text.bodyLarge),
          ),
          const SizedBox(height: ASizes.lg),
          ChipWrap(
            children: [
              for (final badge in HeroData.badges)
                TechChip(badge.label, icon: badge.icon, color: badge.color),
            ],
          ),
          const SizedBox(height: ASizes.xl),
          Wrap(
            spacing: ASizes.md,
            runSpacing: ASizes.md,
            children: [
              AppButton.primary(
                label: MyTexts.viewProjects,
                icon: Icons.rocket_launch_rounded,
                onPressed: () => nav.scrollTo(PortfolioSection.projects),
              ),
              AppButton.outline(
                label: MyTexts.contactMe,
                icon: Icons.mail_outline_rounded,
                onPressed: () => nav.scrollTo(PortfolioSection.contact),
              ),
              if (MyTexts.resumeUrl.isNotEmpty)
                AppButton.outline(
                  label: MyTexts.downloadResume,
                  icon: Icons.download_rounded,
                  onPressed: () => UrlHelper.open(MyTexts.resumeUrl),
                ),
            ],
          ),
          const SizedBox(height: ASizes.xl),
          const SocialLinksRow(showPhone: true),
        ],
      ),
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  const _AvailabilityPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: MyColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(ASizes.radiusPill),
        border: Border.all(color: MyColors.success.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: MyColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              '${MyTexts.availability}  •  ${MyTexts.location}',
              style: context.text.labelMedium?.copyWith(
                color: MyColors.success,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
