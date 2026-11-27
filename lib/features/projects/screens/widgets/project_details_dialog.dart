import 'package:flutter/material.dart';

import '../../../../commons/widgets/buttons/circle_icon_button.dart';
import '../../../../services/firebase/firebase_service.dart';
import '../../../../commons/widgets/chips/tech_chip.dart';
import '../../../../commons/widgets/misc/bullet_list.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/project_model.dart';
import 'project_cover.dart';

class ProjectDetailsDialog extends StatelessWidget {
  const ProjectDetailsDialog({super.key, required this.project});

  final ProjectModel project;

  static Future<void> show(BuildContext context, ProjectModel project) {
    FirebaseService.logEvent('project_view', {'project_id': project.id});
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MyTexts.close,
      barrierColor: MyColors.black.withValues(alpha: 0.6),
      transitionDuration: ASizes.animMedium,
      pageBuilder: (_, _, _) => ProjectDetailsDialog(project: project),
      transitionBuilder: (_, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = project;
    final pad = context.responsive(mobile: ASizes.lg, desktop: ASizes.xl);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.isMobile ? ASizes.md : ASizes.xl),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 820,
            maxHeight: context.screenHeight * 0.9,
          ),
          child: Material(
            color: context.appColors.surface,
            borderRadius: BorderRadius.circular(ASizes.radiusLg),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProjectCover(
                        project: p,
                        height: context.isMobile ? 180 : 260,
                      ),
                      Padding(
                        padding: EdgeInsets.all(pad),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.category.toUpperCase(),
                              style: context.text.labelLarge?.copyWith(
                                color: p.accent,
                              ),
                            ),
                            const SizedBox(height: ASizes.sm),
                            Text(p.title, style: context.text.headlineMedium),
                            const SizedBox(height: ASizes.sm),
                            Wrap(
                              spacing: ASizes.sm,
                              runSpacing: ASizes.sm,
                              children: [
                                TechChip(
                                  p.role,
                                  icon: Icons.person_outline_rounded,
                                ),
                                TechChip(
                                  p.type.label,
                                  icon: Icons.label_outline_rounded,
                                  color: p.accent,
                                ),
                              ],
                            ),
                            const SizedBox(height: ASizes.lg),
                            Text(p.description, style: context.text.bodyLarge),
                            if (p.note != null) ...[
                              const SizedBox(height: ASizes.lg),
                              _NoteBox(text: p.note!, color: p.accent),
                            ],
                            const SizedBox(height: ASizes.lg),
                            _Heading('Key contributions'),
                            BulletList(items: p.contributions, color: p.accent),
                            if (p.keyFeatures.isNotEmpty) ...[
                              const SizedBox(height: ASizes.md),
                              _Heading('Key features'),
                              Wrap(
                                spacing: ASizes.sm,
                                runSpacing: ASizes.sm,
                                children: [
                                  for (final f in p.keyFeatures)
                                    TechChip(
                                      f,
                                      icon: Icons.star_rounded,
                                      color: p.accent,
                                    ),
                                ],
                              ),
                            ],
                            const SizedBox(height: ASizes.lg),
                            _Heading('Technologies'),
                            Wrap(
                              spacing: ASizes.sm,
                              runSpacing: ASizes.sm,
                              children: [
                                for (final t in p.technologies) TechChip(t),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: ASizes.md,
                  right: ASizes.md,
                  child: CircleIconButton(
                    tooltip: MyTexts.close,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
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

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: ASizes.md),
    child: Text(text, style: context.text.titleLarge),
  );
}

class _NoteBox extends StatelessWidget {
  const _NoteBox({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ASizes.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(ASizes.radiusMd),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: color, size: 20),
          const SizedBox(width: ASizes.sm + 2),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
  }
}
