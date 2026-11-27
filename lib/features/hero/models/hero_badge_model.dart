import 'package:flutter/material.dart';

class HeroBadgeModel {
  const HeroBadgeModel({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}
