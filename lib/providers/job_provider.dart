import 'package:flutter/material.dart';

import '../models/job_model.dart';
import '../services/dummy_data.dart';
import '../services/job_service.dart';

class JobProvider extends ChangeNotifier {
  JobProvider({JobService? jobService}) : _jobService = jobService ?? JobService();

  final JobService _jobService;

  bool _isLoading = false;
  String _query = '';
  String _selectedLocation = 'All';
  ExperienceLevel? _selectedExperience;
  bool _remoteOnly = false;
  RangeValues _salaryRange = const RangeValues(50, 240);
  List<JobModel> _allJobs = <JobModel>[];
  final Set<String> _savedJobIds = <String>{};
  final Map<String, String> _applicationStatus = <String, String>{};

  bool get isLoading => _isLoading;
  String get query => _query;
  String get selectedLocation => _selectedLocation;
  ExperienceLevel? get selectedExperience => _selectedExperience;
  bool get remoteOnly => _remoteOnly;
  RangeValues get salaryRange => _salaryRange;
  List<String> get locations => DummyData.locations;

  List<JobModel> get filteredJobs {
    final minimum = (_salaryRange.start * 1000).round();
    final maximum = (_salaryRange.end * 1000).round();
    final search = _query.trim().toLowerCase();

    final jobs =
        _allJobs.where((job) {
          if (_selectedLocation != 'All') {
            if (_selectedLocation == 'Remote') {
              if (!job.isRemote) {
                return false;
              }
            } else if (job.location != _selectedLocation) {
              return false;
            }
          }

          if (_selectedExperience != null && job.experienceLevel != _selectedExperience) {
            return false;
          }

          if (_remoteOnly && !job.isRemote) {
            return false;
          }

          if (job.maxSalary < minimum || job.minSalary > maximum) {
            return false;
          }

          if (search.isNotEmpty) {
            final haystack =
                '${job.title} ${job.company} ${job.location} ${job.skills.join(' ')}'.toLowerCase();
            if (!haystack.contains(search)) {
              return false;
            }
          }

          return true;
        }).map((job) => job.copyWith(isSaved: _savedJobIds.contains(job.id))).toList();

    jobs.sort((a, b) {
      final aiComparison = (b.isAIMatch ? 1 : 0).compareTo(a.isAIMatch ? 1 : 0);
      if (aiComparison != 0) {
        return aiComparison;
      }

      final matchComparison = b.matchScore.compareTo(a.matchScore);
      if (matchComparison != 0) {
        return matchComparison;
      }
      return b.postedAt.compareTo(a.postedAt);
    });

    return jobs;
  }

  List<JobModel> get aiMatches =>
      filteredJobs.where((job) => job.isAIMatch).toList(growable: false);

  List<JobModel> get savedJobs => _allJobs
      .where((job) => _savedJobIds.contains(job.id))
      .map((job) => job.copyWith(isSaved: true))
      .toList(growable: false);

  List<JobModel> get freelanceGigs => filteredJobs
      .where((job) => job.isFreelance || job.jobType == JobType.freelance)
      .toList(growable: false);

  String statusForJob(String jobId) => _applicationStatus[jobId] ?? 'Not Applied';

  Future<void> initialize() async {
    if (_allJobs.isNotEmpty) {
      return;
    }
    await loadJobs();
  }

  Future<void> loadJobs() async {
    _isLoading = true;
    notifyListeners();

    _allJobs = await _jobService.fetchJobs();

    _isLoading = false;
    notifyListeners();
  }

  void updateSearchQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void updateLocation(String location) {
    _selectedLocation = location;
    notifyListeners();
  }

  void updateExperience(ExperienceLevel? value) {
    _selectedExperience = value;
    notifyListeners();
  }

  void updateRemoteOnly(bool value) {
    _remoteOnly = value;
    notifyListeners();
  }

  void updateSalaryRange(RangeValues values) {
    _salaryRange = values;
    notifyListeners();
  }

  void resetFilters() {
    _selectedLocation = 'All';
    _selectedExperience = null;
    _remoteOnly = false;
    _salaryRange = const RangeValues(50, 240);
    notifyListeners();
  }

  void toggleSaved(String jobId) {
    if (_savedJobIds.contains(jobId)) {
      _savedJobIds.remove(jobId);
    } else {
      _savedJobIds.add(jobId);
    }
    notifyListeners();
  }

  Future<bool> applyToJob(String jobId) async {
    _applicationStatus[jobId] = 'Submitting';
    notifyListeners();

    final success = await _jobService.oneClickApply(jobId);
    _applicationStatus[jobId] = success ? 'Submitted' : 'Failed';
    notifyListeners();
    return success;
  }
}
