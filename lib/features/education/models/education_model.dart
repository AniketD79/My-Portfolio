class EducationModel {
  const EducationModel({
    required this.degree,
    required this.institution,
    required this.university,
    required this.score,
    this.period,
  });

  final String degree;
  final String institution;
  final String university;
  final String score;

  /// e.g. "2018 – 2022". Leave null until confirmed.
  final String? period;
}
