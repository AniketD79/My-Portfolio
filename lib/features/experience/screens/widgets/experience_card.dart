import 'package:flutter/material.dart';

import '../../../../commons/widgets/chips/chip_wrap.dart';
import '../../../../commons/widgets/cards/app_card.dart';
import '../../../../commons/widgets/chips/tech_chip.dart';
import '../../../../commons/widgets/misc/bullet_list.dart';
import '../../../../commons/widgets/misc/icon_box.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/experience_model.dart';
import 'engagement_card.dart';

class ExperienceCard extends StatelessWidget {
  const ExperienceCard({super.key, required this.experience});

  final ExperienceModel experience;

  @override
  Widget build(BuildContext context) {
    final e = experience;
    final half = (e.responsibilities.length / 2).ceil();

    return AppCard(
      hoverable: false,
      padding: EdgeInsets.all(
        context.responsive(mobile: ASizes.lg, desktop: ASizes.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Wrap(
            spacing: ASizes.md,
            runSpacing: ASizes.md,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const IconBox(
                icon: Icons.business_center_rounded,
                filled: true,
                size: 56,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(e.role, style: context.text.headlineSmall),
                  const SizedBox(height: 4),
                  Text(
                    e.company,
                    style: context.text.titleMedium?.copyWith(
                      color: MyColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: ASizes.md),
          ChipWrap(
            children: [
              TechChip(e.period, icon: Icons.calendar_month_rounded),
              TechChip(e.location, icon: Icons.location_on_outlined),
              if (e.isCurrent)
                const TechChip(
                  'Current organization',
                  icon: Icons.verified_rounded,
                  color: MyColors.success,
                ),
            ],
          ),
          const SizedBox(height: ASizes.lg),
          Text('Role overview', style: context.text.titleLarge),
          const SizedBox(height: ASizes.md),
          if (context.isMobile)
            BulletList(items: e.responsibilities)
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: BulletList(items: e.responsibilities.sublist(0, half)),
                ),
                const SizedBox(width: ASizes.lg),
                Expanded(
                  child: BulletList(items: e.responsibilities.sublist(half)),
                ),
              ],
            ),
          const SizedBox(height: ASizes.md),
          ChipWrap(children: [for (final t in e.technologies) TechChip(t)]),
          if (e.delivery.isNotEmpty) ...[
            const SizedBox(height: ASizes.lg),
            _DeliveryBlock(points: e.delivery),
          ],
          if (e.engagement != null) ...[
            const SizedBox(height: ASizes.xl),
            EngagementCard(engagement: e.engagement!),
          ],
        ],
      ),
    );
  }
}

/// "Project management & delivery" highlight inside the role card.
class _DeliveryBlock extends StatelessWidget {
  const _DeliveryBlock({required this.points});

  final List<String> points;

  @override
  Widget build(BuildContext context) {
    final half = (points.length / 2).ceil();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ASizes.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ASizes.radiusLg),
        gradient: LinearGradient(
          colors: [
            MyColors.success.withValues(alpha: 0.10),
            MyColors.secondary.withValues(alpha: 0.05),
          ],
        ),
        border: Border.all(color: MyColors.success.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.event_available_rounded,
                color: MyColors.success,
                size: 20,
              ),
              const SizedBox(width: ASizes.sm),
              Expanded(
                child: Text(
                  'Project management & delivery',
                  style: context.text.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: ASizes.xs),
          Text(
            'Planning, scheduling and proactive client partnership.',
            style: context.text.bodySmall,
          ),
          const SizedBox(height: ASizes.md),
          if (context.isMobile)
            BulletList(items: points, color: MyColors.success)
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: BulletList(
                    items: points.sublist(0, half),
                    color: MyColors.success,
                  ),
                ),
                const SizedBox(width: ASizes.lg),
                Expanded(
                  child: BulletList(
                    items: points.sublist(half),
                    color: MyColors.success,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
