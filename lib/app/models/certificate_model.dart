
// lib/app/models/certificate_model.dart
class CertificateModel {
  String id;
  String name;
  String organization;
  String date;

  CertificateModel({
    this.id = '',
    this.name = '',
    this.organization = '',
    this.date = '',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'organization': organization,
    'date': date,
  };

  factory CertificateModel.fromJson(Map<String, dynamic> json) => CertificateModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    organization: json['organization'] ?? '',
    date: json['date'] ?? '',
  );
}


