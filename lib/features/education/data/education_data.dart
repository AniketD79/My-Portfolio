import '../models/education_model.dart';

class EducationData {
  EducationData._();

  // TODO: add graduation year and the college's full name once confirmed.
  static const List<EducationModel> education = [
    EducationModel(
      degree: 'Bachelor of Engineering (B.E.)',
      institution: 'BAMU-affiliated college',
      university: 'Dr. Babasaheb Ambedkar Marathwada University',
      score: 'CGPA 7.87',
    ),
  ];
}
