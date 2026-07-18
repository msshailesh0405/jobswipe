import 'package:flutter/material.dart';
import '../../models/job_model.dart';

class JobDetailsScreen extends StatelessWidget {
  final JobModel job;

  const JobDetailsScreen({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job.role),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                CircleAvatar(
                  radius: 35,
                  child: Text(
                    job.company[0],
                    style: const TextStyle(fontSize: 24),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        job.role,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        job.company,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: Text(job.location),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.work),
                title: Text(job.workMode),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.currency_rupee),
                title: Text(job.stipend),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(job.duration),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Required Skills",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: job.requiredSkills.map((skill) {
                return Chip(label: Text(skill));
              }).toList(),
            ),

            const SizedBox(height: 25),

            const Text(
              "Job Description",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              job.description,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}