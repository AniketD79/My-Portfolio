import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../models/learning_track_model.dart';

class LearningData {
  LearningData._();

  static const List<LearningTrackModel> tracks = [
    LearningTrackModel(
      title: 'Java & Spring Boot',
      level: SkillLevel.expanding,
      icon: Icons.coffee_rounded,
      color: MyColors.primary,
      description:
          'Building REST APIs, understanding Spring architecture, dependency '
          'injection, Hibernate, JPA and database integration.',
      topics: [
        'REST APIs',
        'Dependency Injection',
        'Hibernate',
        'JPA',
        'MySQL',
      ],
    ),
    LearningTrackModel(
      title: 'Python & FastAPI',
      level: SkillLevel.exploring,
      icon: Icons.terminal_rounded,
      color: MyColors.warm,
      description: 'Exploring Python backend development and API development.',
      topics: ['Python', 'FastAPI', 'Async APIs'],
    ),
    LearningTrackModel(
      title: 'Cloud & DevOps',
      level: SkillLevel.planned,
      icon: Icons.cloud_sync_rounded,
      color: MyColors.accent,
      description:
          'Planning to explore cloud technologies, CI/CD pipelines, Docker and '
          'deployment workflows.',
      topics: ['Docker', 'CI/CD', 'Cloud deployment'],
    ),
  ];
}
