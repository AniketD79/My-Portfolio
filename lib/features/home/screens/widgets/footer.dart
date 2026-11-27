import 'package:flutter/material.dart';

import '../../../../commons/widgets/buttons/social_links_row.dart';
import '../../../../commons/widgets/layout/section_wrapper.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../controller/navigation_controller.dart';
import 'brand_logo.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final info = Column(
      crossAxisAlignment: context.isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        BrandLogo(onTap: NavigationController.instance.scrollToTop),
        const SizedBox(height: ASizes.sm + 4),
        Text(
          '© $year ${MyTexts.fullName}. ${MyTexts.footerBuiltWith}.',
          style: context.text.bodySmall,
          textAlign: context.isMobile ? TextAlign.center : TextAlign.start,
        ),
      ],
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.appColors.border)),
      ),
      child: SectionWrapper(
        verticalPadding: ASizes.xl,
        child: context.isMobile
            ? Column(
                children: [
                  info,
                  const SizedBox(height: ASizes.lg),
                  const SocialLinksRow(size: 40, showPhone: true),
                ],
              )
            : Row(
                children: [
                  Expanded(child: info),
                  const SocialLinksRow(size: 40, showPhone: true),
                ],
              ),
      ),
    );
  }
}
