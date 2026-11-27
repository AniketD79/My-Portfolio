import 'package:flutter/material.dart';

import '../../../../commons/widgets/chips/chip_wrap.dart';
import '../../../../commons/widgets/chips/tech_chip.dart';
import '../../../../commons/widgets/misc/hover_builder.dart';
import '../../../../commons/widgets/misc/icon_box.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/project_model.dart';
import 'project_cover.dart';
import 'project_details_dialog.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final ProjectModel project;

  static const _maxChips = 5;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final p = project;
    final radius = BorderRadius.circular(ASizes.radiusLg);

    return HoverBuilder(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) => GestureDetector(
        onTap: () => ProjectDetailsDialog.show(context, p),
        child: AnimatedContainer(
          duration: ASizes.animFast,
          transform: Matrix4.translationValues(0, hovered ? -6 : 0, 0),
          decoration: BoxDecoration(
            color: colors.card,
            borderRadius: radius,
            border: Border.all(
              color: hovered ? p.accent.withValues(alpha: 0.6) : colors.border,
            ),
            boxShadow: [
              BoxShadow(
                color: hovered
                    ? p.accent.withValues(alpha: 0.22)
                    : MyColors.black.withValues(
                        alpha: context.isDark ? 0.15 : 0.04,
                      ),
                blurRadius: hovered ? 36 : 18,
                offset: Offset(0, hovered ? 16 : 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            // spaceBetween pins "View details" to the bottom when the card
            // is stretched to its row's height (EqualHeightRow).
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ProjectCover(project: p, zoomed: hovered),
                        Positioned(
                          top: ASizes.md,
                          left: ASizes.md,
                          child: _TypeBadge(type: p.type),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        ASizes.lg,
                        ASizes.lg,
                        ASizes.lg,
                        ASizes.md,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconBox(
                                icon: p.icon,
                                color: p.accent,
                                size: 38,
                                iconSize: 20,
                              ),
                              const SizedBox(width: ASizes.sm + 4),
                              Expanded(
                                child: Text(
                                  p.category,
                                  style: context.text.labelSmall?.copyWith(
                                    color: p.accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: ASizes.md),
                          Text(p.title, style: context.text.headlineSmall),
                          const SizedBox(height: ASizes.sm),
                          Text(p.summary, style: context.text.bodyMedium),
                          const SizedBox(height: ASizes.md),
                          ChipWrap(
                            gap: 6,
                            children: [
                              for (final t in p.technologies.take(_maxChips))
                                TechChip(t),
                              if (p.technologies.length > _maxChips)
                                TechChip(
                                  '+${p.technologies.length - _maxChips}',
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    ASizes.lg,
                    0,
                    ASizes.lg,
                    ASizes.lg,
                  ),
                  child: Row(
                    children: [
                      Text(
                        MyTexts.viewDetails,
                        style: context.text.titleSmall?.copyWith(
                          color: p.accent,
                        ),
                      ),
                      const SizedBox(width: 6),
                      AnimatedSlide(
                        duration: ASizes.animFast,
                        offset: Offset(hovered ? 0.3 : 0, 0),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: p.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final ProjectType type;

  @override
  Widget build(BuildContext context) {
    final isPro = type == ProjectType.professional;
    final color = isPro ? MyColors.success : MyColors.warm;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: MyColors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(ASizes.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPro ? Icons.verified_rounded : Icons.school_rounded,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            isPro ? 'Professional' : 'Learning project',
            style: context.text.labelSmall?.copyWith(color: MyColors.white),
          ),
        ],
      ),
    );
  }
}
