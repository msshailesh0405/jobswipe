import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/skills_data.dart';
import '../../models/profile_model.dart';
import '../../providers/profile_provider.dart';
import '../../widgets/chips/skill_chip.dart';
import '../../widgets/common/custom_dropdown.dart';
import '../../widgets/common/custom_textfield.dart';
import '../home/home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() =>
      _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final collegeController = TextEditingController();

  final cgpaController = TextEditingController();

  final resumeController = TextEditingController();

  final githubController = TextEditingController();

  final linkedinController = TextEditingController();

  String? selectedBranch;

  String? selectedYear;

  final List<String> selectedSkills = [];

  bool showSkillError = false;

  final branches = [
    "CSE",
    "IT",
    "ECE",
    "EEE",
    "Mechanical",
    "Civil",
    "Other",
  ];

  final years = [
    "1st Year",
    "2nd Year",
    "3rd Year",
    "4th Year",
    "Passout",
  ];

  @override
  void dispose() {
    nameController.dispose();

    collegeController.dispose();

    cgpaController.dispose();

    resumeController.dispose();

    githubController.dispose();

    linkedinController.dispose();

    super.dispose();
  }

  bool get isFormValid {
    return nameController.text.trim().isNotEmpty &&
        collegeController.text.trim().isNotEmpty &&
        selectedBranch != null &&
        selectedYear != null &&
        selectedSkills.isNotEmpty &&
        double.tryParse(cgpaController.text) != null &&
        double.parse(cgpaController.text) >= 0 &&
        double.parse(cgpaController.text) <= 10;
  }

  void submitProfile() {
    setState(() {
      showSkillError = selectedSkills.isEmpty;
    });
    if (!_formKey.currentState!.validate()) return;

    /*if (selectedSkills.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Select at least one skill"),
        ),
      );

      return;
    }*/

    if (selectedSkills.isEmpty) {
      setState(() {
        showSkillError = true;
      });

      return;
    }

    final profile = ProfileModel(
      name: nameController.text.trim(),
      college: collegeController.text.trim(),
      branch: selectedBranch!,
      year: selectedYear!,
      cgpa: double.parse(cgpaController.text),
      skills: selectedSkills,
      resume: resumeController.text.trim(),
      github: githubController.text.trim(),
      linkedin: linkedinController.text.trim(),
    );

    context.read<ProfileProvider>().saveProfile(profile);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: AppBar(
        title: const Text("Create Profile"),
      ),*/

      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: () => setState(() {}),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Create Your Profile",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Complete your profile once and apply to internships with a single swipe.",
                ),

                const SizedBox(height: 25),

                CustomTextField(
                  controller: nameController,
                  label: "Full Name",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter your name";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                CustomTextField(
                  controller: collegeController,
                  label: "College",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter college name";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                CustomDropdown(
                  label: "Branch",
                  value: selectedBranch,
                  items: branches,
                  onChanged: (value) {
                    setState(() {
                      selectedBranch = value;
                    });
                  },
                ),

                const SizedBox(height: 18),

                CustomDropdown(
                  label: "Year",
                  value: selectedYear,
                  items: years,
                  onChanged: (value) {
                    setState(() {
                      selectedYear = value;
                    });
                  },
                ),

                const SizedBox(height: 18),

                CustomTextField(
                  controller: cgpaController,
                  label: "CGPA",

                  keyboardType: const TextInputType.numberWithOptions(decimal: true),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter CGPA";
                    }

                    final cgpa = double.tryParse(value);

                    if (cgpa == null) {
                      return "Invalid CGPA";
                    }

                    if (cgpa < 0 || cgpa > 10) {
                      return "CGPA must be between 0 and 10";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 25),

                const Text(
                  "Skills",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Select at least one skill",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 15),

                if (selectedSkills.isNotEmpty) ...[
                  Text(
                    "Selected Skills (${selectedSkills.length})",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: selectedSkills.map((skill) {
                      return Chip(
                        label: Text(skill),

                        deleteIcon: const Icon(Icons.close,size:18),

                        onDeleted: () {
                          setState(() {
                            selectedSkills.remove(skill);
                          });
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),
                ],

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: SkillsData.skills.map((skill) {

                    return SkillChip(

                      skill: skill,

                      selected: selectedSkills.contains(skill),

                      onTap: () {

                        setState(() {

                          if(selectedSkills.contains(skill)){
                            selectedSkills.remove(skill);
                          }else{
                            selectedSkills.add(skill);
                          }
                          showSkillError = selectedSkills.isEmpty;

                        });

                      },

                    );

                  }).toList(),
                ),
                if (showSkillError)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      "Please select at least one skill",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),

                const SizedBox(height:30),
                CustomTextField(
                  controller: resumeController,
                  label: "Resume URL (Optional)",
                  keyboardType: TextInputType.url,
                ),

                const SizedBox(height:18),
                CustomTextField(
                  controller: githubController,
                  label: "GitHub URL (Optional)",
                  keyboardType: TextInputType.url,
                  prefixIcon: Icons.code,
                ),

                const SizedBox(height:18),
                CustomTextField(
                  controller: linkedinController,
                  label: "LinkedIn URL (Optional)",
                  keyboardType: TextInputType.url,
                ),

                const SizedBox(height:30),
                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: const Row(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Icon(
                        Icons.info_outline,
                        color: Colors.blue,
                      ),

                      SizedBox(width:10),

                      Expanded(
                        child: Text(
                          "You'll only create your profile once. Every application will use this profile automatically.",
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height:30),
                SizedBox(
                  width: double.infinity,

                  height: 55,

                  child: ElevatedButton(

                    onPressed:submitProfile,

                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      "Create Profile",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height:25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}