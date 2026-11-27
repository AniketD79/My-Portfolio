import 'package:flutter/material.dart';

import '../../../../commons/widgets/misc/info_tile.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../../../utils/helpers/url_helper.dart';

class ContactInfoCard extends StatelessWidget {
  const ContactInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        context.responsive(mobile: ASizes.lg, desktop: ASizes.xl),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ASizes.radiusLg),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            MyColors.primary.withValues(alpha: context.isDark ? 0.22 : 0.12),
            MyColors.secondary.withValues(alpha: context.isDark ? 0.12 : 0.08),
          ],
        ),
        border: Border.all(color: MyColors.primary.withValues(alpha: 0.25)),
      ),
      // spaceBetween pins the availability note to the bottom when this card
      // is stretched to match the form's height.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Contact details', style: context.text.headlineSmall),
              const SizedBox(height: ASizes.sm),
              Text(
                'Reach out directly through any of these channels.',
                style: context.text.bodyMedium,
              ),
              const SizedBox(height: ASizes.xl),
              InfoTile(
                icon: Icons.email_rounded,
                label: 'Email',
                value: MyTexts.email,
                color: MyColors.primary,
                onTap: () => UrlHelper.email(MyTexts.email),
              ),
              const SizedBox(height: ASizes.lg),
              InfoTile(
                icon: Icons.phone_rounded,
                label: 'Phone',
                value: MyTexts.phone,
                color: MyColors.secondary,
                onTap: () => UrlHelper.call(MyTexts.phoneDial),
              ),
              const SizedBox(height: ASizes.lg),
              // Every channel is listed once as its own row — no duplicate
              // icon buttons underneath.
              if (MyTexts.linkedInUrl.isNotEmpty) ...[
                InfoTile(
                  icon: Icons.work_outline_rounded,
                  label: 'LinkedIn',
                  value: 'View profile',
                  color: MyColors.info,
                  onTap: () => UrlHelper.open(MyTexts.linkedInUrl),
                ),
                const SizedBox(height: ASizes.lg),
              ],
              if (MyTexts.githubUrl.isNotEmpty) ...[
                InfoTile(
                  icon: Icons.code_rounded,
                  label: 'GitHub',
                  value: 'View repositories',
                  color: MyColors.success,
                  onTap: () => UrlHelper.open(MyTexts.githubUrl),
                ),
                const SizedBox(height: ASizes.lg),
              ],
              const InfoTile(
                icon: Icons.location_on_rounded,
                label: 'Location',
                value: MyTexts.location,
                color: MyColors.warm,
              ),
            ],
          ),
          const SizedBox(height: ASizes.xl),
          const _AvailabilityNote(),
        ],
      ),
    );
  }
}

/// "Open to opportunities · replies within a day" footer of the card.
class _AvailabilityNote extends StatelessWidget {
  const _AvailabilityNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ASizes.md),
      decoration: BoxDecoration(
        color: MyColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(ASizes.radiusMd),
        border: Border.all(color: MyColors.success.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: MyColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: ASizes.sm + 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MyTexts.availability,
                  style: context.text.titleSmall?.copyWith(
                    color: MyColors.success,
                  ),
                ),
                const SizedBox(height: 2),
                Text(MyTexts.replyTime, style: context.text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
