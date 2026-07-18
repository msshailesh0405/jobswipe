import 'package:flutter/material.dart';
import '../../models/job_model.dart';

import '../../screens/jobs/job_details_screen.dart';
class JobCard extends StatelessWidget {
  final JobModel job;

  const JobCard({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => JobDetailsScreen(job: job),
          ),
        );
      },
      child: Container(
        width: 340,
        height: 360, // IMPORTANT
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
      
        child: Padding(
          padding: const EdgeInsets.all(22),
      
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
      
            children: [
      
              // Header
              Row(
                children: [
      
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.indigo.shade100,
                    child: Text(
                      job.company[0],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
      
                  const SizedBox(width: 15),
      
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
      
                        Text(
                          job.role,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
      
                        const SizedBox(height: 4),
      
                        Text(
                          job.company,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
      
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.bookmark_border),
                  ),
                ],
              ),
      
              const SizedBox(height: 16),
      
              // Badges
              Row(
                children: [
      
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(job.workMode),
                  ),
      
                  const SizedBox(width: 10),
      
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(job.stipend),
                  ),
                ],
              ),
      
              const SizedBox(height: 16),
      
              const Text(
                "Skills",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
      
              const SizedBox(height: 10),
      
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: job.requiredSkills.take(4).map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.shade100,
                    ),
                    child: Text(skill),
                  );
                }).toList(),
              ),
      
              const Spacer(),
      
              Row(
                children: [
                  const Icon(Icons.location_on, size: 18),
                  const SizedBox(width: 5),
                  Text(job.location),
                ],
              ),
      
              const SizedBox(height: 12),
      
              Row(
                children: [
                  const Icon(Icons.schedule, size: 18),
                  const SizedBox(width: 5),
                  Text(job.duration),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}