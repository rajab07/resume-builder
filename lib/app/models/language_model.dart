
class LanguageModel {
  String id;
  String name;
  String proficiency; // Beginner, Intermediate, Fluent, Native

  LanguageModel({
    this.id = '',
    this.name = '',
    this.proficiency = 'Intermediate',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'proficiency': proficiency,
  };

  factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    proficiency: json['proficiency'] ?? 'Intermediate',
  );
}