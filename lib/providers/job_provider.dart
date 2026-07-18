import 'package:flutter/material.dart';

import '../data/jobs_data.dart';
import '../models/job_model.dart';

class JobProvider extends ChangeNotifier {

  final List<JobModel> _jobs = JobsData.jobs;

  List<JobModel> get jobs => _jobs;

  List<JobModel> get remainingJobs =>
      _jobs.where((e) => e.status == JobStatus.unseen).toList();

  List<JobModel> get appliedJobs =>
      _jobs.where((e) => e.status == JobStatus.applied).toList();

  List<JobModel> get skippedJobs =>
      _jobs.where((e) => e.status == JobStatus.skipped).toList();

  List<JobModel> get savedJobs =>
      _jobs.where((e) => e.isSaved).toList();

  void apply(JobModel job){

    job.status = JobStatus.applied;

    notifyListeners();

  }

  void skip(JobModel job){

    job.status = JobStatus.skipped;

    notifyListeners();

  }

  void withdraw(JobModel job){

    job.status = JobStatus.unseen;

    notifyListeners();

  }

  void save(JobModel job){

    job.isSaved = !job.isSaved;

    notifyListeners();

  }
}