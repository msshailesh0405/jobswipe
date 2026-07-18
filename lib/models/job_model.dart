enum JobStatus {
  unseen,
  applied,
  skipped,
}

class JobModel {
  final String id;

  final String role;

  final String company;

  final String description;

  final String stipend;

  final String location;

  final String workMode;

  final String duration;

  final List<String> requiredSkills;

  final List<String> preferredSkills;

  final bool matchEligible;

  bool isSaved;

  JobStatus status;

  JobModel({
    required this.id,
    required this.role,
    required this.company,
    this.description =
  "Design and develop Flutter applications, collaborate with cross-functional teams, write clean code, participate in code reviews, and help build scalable mobile products.",
    required this.stipend,
    required this.location,
    required this.workMode,
    required this.duration,
    required this.requiredSkills,
    required this.preferredSkills,
    this.matchEligible = false,
    this.isSaved = false,
    this.status = JobStatus.unseen,
  });
}