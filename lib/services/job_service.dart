import '../models/job_model.dart';
import 'dummy_data.dart';

class JobService {
  Future<List<JobModel>> fetchJobs() async {
    await Future<void>.delayed(const Duration(milliseconds: 420));
    return DummyData.jobs;
  }

  Future<bool> oneClickApply(String jobId) async {
    await Future<void>.delayed(const Duration(milliseconds: 380));
    return true;
  }

  Future<List<JobModel>> fetchRecommendedJobs(String userId) async {
    await Future<void>.delayed(const Duration(milliseconds: 460));
    return DummyData.jobs.where((job) => job.isAIMatch).toList(growable: false);
  }
}
