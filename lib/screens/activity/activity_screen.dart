import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/job_provider.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JobProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Activity"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          const Text(
            "Applied Jobs",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          if (provider.appliedJobs.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text("No applied jobs"),
              ),
            ),

          ...provider.appliedJobs.map(
                (job) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.work),
                ),
                title: Text(job.role),
                subtitle: Text(job.company),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Applied"),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Skipped Jobs",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          if (provider.skippedJobs.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text("No skipped jobs"),
              ),
            ),

          ...provider.skippedJobs.map(
                (job) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.close),
                ),
                title: Text(job.role),
                subtitle: Text(job.company),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Skipped"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}