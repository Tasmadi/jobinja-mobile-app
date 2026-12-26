import 'company.dart';
import 'job_location.dart';
import 'salary.dart';

class Job {
  String id;
  String title;
  Company company;
  JobLocation location;
  String contractType;
  Salary salary;
  String publishedAt;
  String experienceLevel;
  bool isRemote;
  String? description;
  List<String> skills;

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.contractType,
    required this.salary,
    required this.publishedAt,
    this.experienceLevel = '-',
    this.isRemote = false,
    this.description,
    this.skills = const [],
  });

  String get salaryDisplay {
    return salary.display;
  }

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '') as String,
      company: Company.fromJson(
        (json['company'] as Map<String, dynamic>?) ?? {},
      ),
      location: JobLocation.fromJson(
        json['location'] as Map<String, dynamic>?,
      ),
      contractType: (json['contract_type'] ?? '-') as String,
      salary: Salary.fromJson(
        json['salary'] as Map<String, dynamic>?,
      ),
      publishedAt: (json['published_at'] ?? '') as String,
      experienceLevel: (json['experience_level'] ?? '-') as String,
      isRemote: (json['is_remote'] ?? false) as bool,
      description: json['description'] as String?,
      skills: (json['skills'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company': company.toJson(),
      'location': location.toJson(),
      'contract_type': contractType,
      'salary': salary.toJson(),
      'published_at': publishedAt,
      'experience_level': experienceLevel,
      'is_remote': isRemote,
      'description': description,
      'skills': skills,
    };
  }
}
