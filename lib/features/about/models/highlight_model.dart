import 'package:flutter/material.dart';

/// A labelled fact such as "Platforms → Android and iOS".
class HighlightModel {
  const HighlightModel({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
}

/// Big number + caption, e.g. "2+ / Years of experience".
class StatModel {
  const StatModel({required this.value, required this.caption});

  final String value;
  final String caption;
}
