import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class Job {
  const Job({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.salary,
    required this.company,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      salary: json['salary'] as String,
      company: json['company'] as String,
    );
  }

  final String id;

  final String title;

  final String description;

  final String location;

  final String salary;

  final String company;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'salary': salary,
      'company': company,
    };
  }
}
