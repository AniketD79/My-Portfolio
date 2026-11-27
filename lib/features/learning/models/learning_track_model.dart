import 'package:flutter/material.dart';

import '../../../utils/constants/enums.dart';

class LearningTrackModel {
  const LearningTrackModel({
    required this.title,
    required this.description,
    required this.level,
    required this.icon,
    required this.color,
    this.topics = const [],
  });

  final String title;
  final String description;
  final SkillLevel level;
  final IconData icon;
  final Color color;
  final List<String> topics;
}
