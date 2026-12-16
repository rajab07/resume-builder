
// lib/app/models/education_model.dart
class EducationModel {
  String id;
  String degree;
  String university;
  String startDate;
  String endDate;
  String cgpa;
  String description;

  EducationModel({
    this.id = '',
    this.degree = '',
    this.university = '',
    this.startDate = '',
    this.endDate = '',
    this.cgpa = '',
    this.description = '',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'degree': degree,
    'university': university,
    'startDate': startDate,
    'endDate': endDate,
    'cgpa': cgpa,
    'description': description,
  };

  factory EducationModel.fromJson(Map<String, dynamic> json) => EducationModel(
    id: json['id'] ?? '',
    degree: json['degree'] ?? '',
    university: json['university'] ?? '',
    startDate: json['startDate'] ?? '',
    endDate: json['endDate'] ?? '',
    cgpa: json['cgpa'] ?? '',
    description: json['description'] ?? '',
  );
}
