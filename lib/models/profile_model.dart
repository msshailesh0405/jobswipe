class ProfileModel {
  String name;
  String college;
  String branch;
  String year;
  double cgpa;

  List<String> skills;

  String resume;

  String github;

  String linkedin;

  ProfileModel({
    required this.name,
    required this.college,
    required this.branch,
    required this.year,
    required this.cgpa,
    required this.skills,
    required this.resume,
    required this.github,
    required this.linkedin,
  });
}