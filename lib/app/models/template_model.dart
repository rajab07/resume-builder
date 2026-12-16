import 'package:flutter/material.dart';

class TemplateModel {
  final String id;
  final String name;
  final String category;
  final String imagePath;
  final bool isPremium;
  final bool isPopular;
  final String description;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;

  TemplateModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imagePath,
    this.isPremium = false,
    this.isPopular = false,
    this.description = '',
    this.primaryColor = Colors.blue,
    this.secondaryColor = Colors.white,
    this.accentColor = Colors.green,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'imagePath': imagePath,
    'isPremium': isPremium,
    'isPopular': isPopular,
    'description': description,
    'primaryColor': primaryColor.value,
    'secondaryColor': secondaryColor.value,
    'accentColor': accentColor.value,
  };

  factory TemplateModel.fromJson(Map<String, dynamic> json) => TemplateModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    category: json['category'] ?? '',
    imagePath: json['imagePath'] ?? '',
    isPremium: json['isPremium'] ?? false,
    isPopular: json['isPopular'] ?? false,
    description: json['description'] ?? '',
    primaryColor: Color(json['primaryColor'] ?? 0xFF1976D2),
    secondaryColor: Color(json['secondaryColor'] ?? 0xFFFFFFFF),
    accentColor: Color(json['accentColor'] ?? 0xFF4CAF50),
  );
}