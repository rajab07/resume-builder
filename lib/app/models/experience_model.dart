
// lib/app/models/experience_model.dart
class ExperienceModel {
  String id;
  String company;
  String role;
  String location;
  String startDate;
  String endDate;
  String description;
  bool isCurrent;

  ExperienceModel({
    this.id = '',
    this.company = '',
    this.role = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
    this.isCurrent = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'company': company,
    'role': role,
    'location': location,
    'startDate': startDate,
    'endDate': endDate,
    'description': description,
    'isCurrent': isCurrent,
  };

  factory ExperienceModel.fromJson(Map<String, dynamic> json) => ExperienceModel(
    id: json['id'] ?? '',
    company: json['company'] ?? '',
    role: json['role'] ?? '',
    location: json['location'] ?? '',
    startDate: json['startDate'] ?? '',
    endDate: json['endDate'] ?? '',
    description: json['description'] ?? '',
    isCurrent: json['isCurrent'] ?? false,
  );
}
