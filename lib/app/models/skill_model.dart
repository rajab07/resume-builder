
// lib/app/models/skill_model.dart
class SkillModel {
  String id;
  String name;
  int level; // 1-5

  SkillModel({
    this.id = '',
    this.name = '',
    this.level = 3,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'level': level,
  };

  factory SkillModel.fromJson(Map<String, dynamic> json) => SkillModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    level: json['level'] ?? 3,
  );
}
