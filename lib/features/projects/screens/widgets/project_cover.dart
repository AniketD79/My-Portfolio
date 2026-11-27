import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/constants/sizes.dart';
import '../../models/project_model.dart';

/// Cover image for a project. Supports SVG and raster assets, so the
/// illustrations can later be swapped for real screenshots.
class ProjectCover extends StatelessWidget {
  const ProjectCover({
    super.key,
    required this.project,
    this.height = ASizes.projectCoverHeight,
    this.zoomed = false,
  });

  final ProjectModel project;
  final double height;
  final bool zoomed;

  @override
  Widget build(BuildContext context) {
    final isSvg = project.image.toLowerCase().endsWith('.svg');
    final image = isSvg
        ? SvgPicture.asset(
            project.image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: height,
          )
        : Image.asset(
            project.image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: height,
          );

    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRect(
        child: AnimatedScale(
          scale: zoomed ? 1.06 : 1,
          duration: ASizes.animMedium,
          curve: Curves.easeOut,
          child: image,
        ),
      ),
    );
  }
}
