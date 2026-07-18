import '../models/job_model.dart';

class JobsData {
  static List<JobModel> jobs = [

    JobModel(
      id: "J001",
      role: "Frontend Developer Intern",
      company: "Relyntis",
      description:
      "Work on modern frontend applications using React and REST APIs.",

      stipend: "₹8,000/month",

      location: "Hyderabad",

      workMode: "On-site",

      duration: "6 Months",

      requiredSkills: [
        "React",
        "HTML",
        "CSS",
      ],

      preferredSkills: [
        "JavaScript",
        "Git",
      ],
    ),

    JobModel(
      id: "J002",
      role: "Backend Developer Intern",

      company: "Relyntis",

      description:
      "Build scalable backend APIs using Node.js.",

      stipend: "₹8,000/month",

      location: "Remote",

      workMode: "Remote",

      duration: "6 Months",

      requiredSkills: [
        "Node.js",
        "REST API",
      ],

      preferredSkills: [
        "MongoDB",
        "Docker",
      ],
    ),

    JobModel(
      id: "J003",

      role: "Full Stack Intern",

      company: "Relyntis",

      description:
      "Develop full stack applications using React and Node.",

      stipend: "₹10,000/month",

      location: "Hyderabad",

      workMode: "Hybrid",

      duration: "6 Months",

      requiredSkills: [
        "React",
        "Node.js",
        "MySQL",
      ],

      preferredSkills: [
        "Docker",
      ],

      matchEligible: true,
    ),
  ];
}