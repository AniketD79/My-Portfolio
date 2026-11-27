/// A notable engagement inside a role (e.g. an onsite client visit).
class EngagementModel {
  const EngagementModel({
    required this.title,
    required this.subtitle,
    required this.points,
    this.recognition,
  });

  final String title;
  final String subtitle;
  final List<String> points;
  final String? recognition;
}

class ExperienceModel {
  const ExperienceModel({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.responsibilities,
    required this.technologies,
    this.isCurrent = false,
    this.delivery = const [],
    this.engagement,
  });

  final String company;
  final String role;
  final String period;
  final String location;
  final bool isCurrent;
  final List<String> responsibilities;
  final List<String> technologies;

  /// Project management & delivery responsibilities (planning, scheduling,
  /// manpower, client proactiveness).
  final List<String> delivery;
  final EngagementModel? engagement;
}
