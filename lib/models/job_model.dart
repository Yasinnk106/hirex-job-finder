enum JobType { fullTime, partTime, contract, freelance }

enum ExperienceLevel { entry, mid, senior, lead }

class JobModel {
  const JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.description,
    required this.minSalary,
    required this.maxSalary,
    required this.isRemote,
    required this.experienceLevel,
    required this.jobType,
    required this.companyRating,
    required this.skills,
    required this.postedAt,
    this.isSaved = false,
    this.isAIMatch = false,
    this.matchScore = 0,
    this.isFreelance = false,
  });

  final String id;
  final String title;
  final String company;
  final String location;
  final String description;
  final int minSalary;
  final int maxSalary;
  final bool isRemote;
  final ExperienceLevel experienceLevel;
  final JobType jobType;
  final double companyRating;
  final List<String> skills;
  final DateTime postedAt;
  final bool isSaved;
  final bool isAIMatch;
  final int matchScore;
  final bool isFreelance;

  String get salaryText => '\$${(minSalary / 1000).round()}k - \$${(maxSalary / 1000).round()}k';

  String get experienceLabel => switch (experienceLevel) {
    ExperienceLevel.entry => 'Entry',
    ExperienceLevel.mid => 'Mid',
    ExperienceLevel.senior => 'Senior',
    ExperienceLevel.lead => 'Lead',
  };

  String get jobTypeLabel => switch (jobType) {
    JobType.fullTime => 'Full-time',
    JobType.partTime => 'Part-time',
    JobType.contract => 'Contract',
    JobType.freelance => 'Freelance',
  };

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'] as String,
      title: json['title'] as String,
      company: json['company'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
      minSalary: json['minSalary'] as int,
      maxSalary: json['maxSalary'] as int,
      isRemote: json['isRemote'] as bool,
      experienceLevel: _experienceFromString((json['experienceLevel'] as String?) ?? ''),
      jobType: _jobTypeFromString((json['jobType'] as String?) ?? ''),
      companyRating: (json['companyRating'] as num).toDouble(),
      skills: List<String>.from(json['skills'] as List<dynamic>),
      postedAt: DateTime.parse(json['postedAt'] as String),
      isSaved: json['isSaved'] as bool? ?? false,
      isAIMatch: json['isAIMatch'] as bool? ?? false,
      matchScore: json['matchScore'] as int? ?? 0,
      isFreelance: json['isFreelance'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company': company,
      'location': location,
      'description': description,
      'minSalary': minSalary,
      'maxSalary': maxSalary,
      'isRemote': isRemote,
      'experienceLevel': experienceLevel.name,
      'jobType': jobType.name,
      'companyRating': companyRating,
      'skills': skills,
      'postedAt': postedAt.toIso8601String(),
      'isSaved': isSaved,
      'isAIMatch': isAIMatch,
      'matchScore': matchScore,
      'isFreelance': isFreelance,
    };
  }

  JobModel copyWith({
    String? id,
    String? title,
    String? company,
    String? location,
    String? description,
    int? minSalary,
    int? maxSalary,
    bool? isRemote,
    ExperienceLevel? experienceLevel,
    JobType? jobType,
    double? companyRating,
    List<String>? skills,
    DateTime? postedAt,
    bool? isSaved,
    bool? isAIMatch,
    int? matchScore,
    bool? isFreelance,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      company: company ?? this.company,
      location: location ?? this.location,
      description: description ?? this.description,
      minSalary: minSalary ?? this.minSalary,
      maxSalary: maxSalary ?? this.maxSalary,
      isRemote: isRemote ?? this.isRemote,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      jobType: jobType ?? this.jobType,
      companyRating: companyRating ?? this.companyRating,
      skills: skills ?? this.skills,
      postedAt: postedAt ?? this.postedAt,
      isSaved: isSaved ?? this.isSaved,
      isAIMatch: isAIMatch ?? this.isAIMatch,
      matchScore: matchScore ?? this.matchScore,
      isFreelance: isFreelance ?? this.isFreelance,
    );
  }

  static ExperienceLevel _experienceFromString(String value) {
    switch (value) {
      case 'entry':
        return ExperienceLevel.entry;
      case 'mid':
        return ExperienceLevel.mid;
      case 'senior':
        return ExperienceLevel.senior;
      case 'lead':
        return ExperienceLevel.lead;
      default:
        return ExperienceLevel.mid;
    }
  }

  static JobType _jobTypeFromString(String value) {
    switch (value) {
      case 'fullTime':
        return JobType.fullTime;
      case 'partTime':
        return JobType.partTime;
      case 'contract':
        return JobType.contract;
      case 'freelance':
        return JobType.freelance;
      default:
        return JobType.fullTime;
    }
  }
}
