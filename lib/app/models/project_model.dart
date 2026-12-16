
// lib/app/models/project_model.dart
class ProjectModel {
  String id;
  String title;
  String technology;
  String description;
  String githubLink;
  String liveLink;

  ProjectModel({
    this.id = '',
    this.title = '',
    this.technology = '',
    this.description = '',
    this.githubLink = '',
    this.liveLink = '',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'technology': technology,
    'description': description,
    'githubLink': githubLink,
    'liveLink': liveLink,
  };

  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
    id: json['id'] ?? '',
    title: json['title'] ?? '',
    technology: json['technology'] ?? '',
    description: json['description'] ?? '',
    githubLink: json['githubLink'] ?? '',
    liveLink: json['liveLink'] ?? '',
  );
}
