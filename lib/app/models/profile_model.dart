// lib/app/models/profile_model.dart
class ProfileModel {
  String id;
  String name;
  String profession;
  String email;
  String phone;
  String address;
  String website;
  String linkedin;
  String github;
  String portfolio;
  String about;
  String profileImage;

  ProfileModel({
    this.id = '',
    this.name = '',
    this.profession = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.website = '',
    this.linkedin = '',
    this.github = '',
    this.portfolio = '',
    this.about = '',
    this.profileImage = '',
  });

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'profession': profession,
    'email': email,
    'phone': phone,
    'address': address,
    'website': website,
    'linkedin': linkedin,
    'github': github,
    'portfolio': portfolio,
    'about': about,
    'profileImage': profileImage,
  };

  /// Create from JSON
  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    profession: json['profession'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    address: json['address'] ?? '',
    website: json['website'] ?? '',
    linkedin: json['linkedin'] ?? '',
    github: json['github'] ?? '',
    portfolio: json['portfolio'] ?? '',
    about: json['about'] ?? '',
    profileImage: json['profileImage'] ?? '',
  );
}
