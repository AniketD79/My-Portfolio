import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../commons/widgets/misc/bullet_list.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/experience_model.dart';

/// Highlighted block for an onsite / client engagement inside a role.
class EngagementCard extends StatelessWidget {
  const EngagementCard({super.key, required this.engagement});

  final EngagementModel engagement;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.flight_takeoff_rounded,
              color: MyColors.accent,
              size: 20,
            ),
            const SizedBox(width: ASizes.sm),
            Expanded(
              child: Text(engagement.title, style: context.text.titleLarge),
            ),
          ],
        ),
        const SizedBox(height: ASizes.xs),
        Text(engagement.subtitle, style: context.text.bodySmall),
        const SizedBox(height: ASizes.md),
        BulletList(items: engagement.points, color: MyColors.accent),
        if (engagement.recognition != null) ...[
          const SizedBox(height: ASizes.xs),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: MyColors.warning.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(ASizes.radiusMd),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: MyColors.warning,
                  size: 20,
                ),
                const SizedBox(width: ASizes.sm),
                Flexible(
                  child: Text(
                    engagement.recognition!,
                    style: context.text.titleSmall?.copyWith(
                      color: MyColors.warning,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    return Container(
      padding: const EdgeInsets.all(ASizes.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ASizes.radiusLg),
        gradient: LinearGradient(
          colors: [
            MyColors.accent.withValues(alpha: 0.10),
            MyColors.primary.withValues(alpha: 0.06),
          ],
        ),
        border: Border.all(color: MyColors.accent.withValues(alpha: 0.3)),
      ),
      child: context.isMobile
          ? content
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: content),
                const SizedBox(width: ASizes.lg),
                SvgPicture.asset(MyImages.hongKong, width: 180),
              ],
            ),
    );
  }
}
