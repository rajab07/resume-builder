// lib/app/utils/app_colors.dart
import 'package:flutter/material.dart';

/// Application color constants
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF00D2FF);
  static const Color accent = Color(0xFFFF6B6B);
  
  // Background Colors
  static const Color backgroundDark = Color(0xFF0A0A1A);
  static const Color backgroundLight = Color(0xFFF5F5FF);
  
  // Glass Effect Colors
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0C0);
  static const Color textDark = Color(0xFF1A1A2E);
  
  // Gradient Colors
  static const List<Color> gradientColors = [
    Color(0xFF6C63FF),
    Color(0xFF00D2FF),
    Color(0xFFFF6B6B),
  ];
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFB300);
  static const Color info = Color(0xFF2196F3);
}

// lib/app/utils/app_strings.dart
class AppStrings {
  // App Name
  static const String appName = 'AI Resume Builder';
  
  // Splash Screen
  static const String splashTitle = 'Build Your Dream Resume';
  static const String splashSubtitle = 'AI-Powered Professional Resume Builder';
  
  // Home Screen
  static const String homeTitle = 'Resume Builder';
  static const String createResume = 'Create Resume';
  static const String templates = 'Templates';
  static const String coverLetter = 'Cover Letter';
  static const String savedResume = 'Saved Resumes';
  static const String settings = 'Settings';
  
  // Profile Sections
  static const String personalInfo = 'Personal Information';
  static const String education = 'Education';
  static const String experience = 'Experience';
  static const String skills = 'Skills';
  static const String projects = 'Projects';
  static const String certificates = 'Certificates';
  static const String languages = 'Languages';
  
  // Common Actions
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String preview = 'Preview';
  static const String generate = 'Generate';
  static const String download = 'Download';
  static const String share = 'Share';
  static const String print = 'Print';
  static const String back = 'Back';
}
