/// Portfolio page sections, in display order. Used by navigation & scrolling.
enum PortfolioSection {
  home('Home'),
  about('About'),
  experience('Experience'),
  projects('Projects'),
  skills('Skills'),
  achievements('Achievements'),
  education('Education'),
  learning('Learning'),
  contact('Contact');

  const PortfolioSection(this.label);
  final String label;

  /// Sections shown as links in the navigation bar.
  static List<PortfolioSection> get navItems => [
    about,
    experience,
    projects,
    skills,
    achievements,
    learning,
    contact,
  ];
}

/// Whether a project was delivered professionally or built for learning.
enum ProjectType {
  professional('Professional'),
  learning('Learning');

  const ProjectType(this.label);
  final String label;
}

/// Filter options in the projects section.
enum ProjectFilter {
  all('All'),
  professional('Professional'),
  learning('Learning');

  const ProjectFilter(this.label);
  final String label;
}

/// Honest proficiency level for a skill or learning track.
enum SkillLevel {
  professional('Professional'),
  expanding('Currently expanding'),
  exploring('Exploring'),
  planned('Future learning');

  const SkillLevel(this.label);
  final String label;
}

/// Status of the contact form submission.
enum SubmitStatus { idle, loading, success, error }
