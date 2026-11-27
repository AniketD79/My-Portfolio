import 'package:flutter/material.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/layout/equal_height_row.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/context_extensions.dart';
import 'widgets/contact_form.dart';
import 'widgets/contact_info_card.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.contactEyebrow,
            title: MyTexts.contactTitle,
            subtitle: MyTexts.contactSubtitle,
          ),
          if (context.isDesktop)
            const EqualHeightRow(
              columns: 2,
              flex: [4, 6],
              spacing: ASizes.xl,
              children: [
                FadeInOnScroll(child: ContactInfoCard()),
                FadeInOnScroll(
                  delay: Duration(milliseconds: 120),
                  child: ContactForm(),
                ),
              ],
            )
          else
            const Column(
              children: [
                FadeInOnScroll(child: ContactInfoCard()),
                SizedBox(height: ASizes.lg),
                FadeInOnScroll(child: ContactForm()),
              ],
            ),
        ],
      ),
    );
  }
}
