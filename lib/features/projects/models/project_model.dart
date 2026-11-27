import 'package:flutter/material.dart';

import '../../../utils/constants/enums.dart';

class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.role,
    required this.type,
    required this.summary,
    required this.description,
    required this.contributions,
    required this.technologies,
    required this.image,
    required this.icon,
    required this.accent,
    this.keyFeatures = const [],
    this.note,
  });

  final String id;
  final String title;
  final String category;
  final String role;
  final ProjectType type;

  /// One-liner shown on the card.
  final String summary;

  /// Full description shown in the details dialog.
  final String description;
  final List<String> contributions;
  final List<String> keyFeatures;
  final List<String> technologies;

  /// Cover image asset (SVG or raster).
  final String image;
  final IconData icon;
  final Color accent;

  /// Optional "why this matters" call-out.
  final String? note;
}
