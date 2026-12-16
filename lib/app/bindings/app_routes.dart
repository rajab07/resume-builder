
import 'package:ai_resume_builder/app/views/cover_letter_screen.dart';
import 'package:ai_resume_builder/app/views/education.dart';
import 'package:ai_resume_builder/app/views/experience.dart';
import 'package:ai_resume_builder/app/views/home_screen.dart';
import 'package:ai_resume_builder/app/views/personal_info.dart';
import 'package:ai_resume_builder/app/views/profile_screen.dart';
import 'package:ai_resume_builder/app/views/resume_preview.dart';
import 'package:ai_resume_builder/app/views/settings.dart';
import 'package:ai_resume_builder/app/views/skills.dart';
import 'package:ai_resume_builder/app/views/splash_screen.dart';
import 'package:ai_resume_builder/app/views/templates.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String personalInfo = '/personal-info';
  static const String education = '/education';
  static const String experience = '/experience';
  static const String skills = '/skills';
  static const String templates = '/templates';
  static const String resumePreview = '/resume-preview';
  static const String coverLetter = '/cover-letter';
  static const String settings = '/settings';

  static List<GetPage> routes = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(name: personalInfo, page: () => const PersonalInfoScreen()),
    GetPage(name: education, page: () => const EducationScreen()),
    GetPage(name: experience, page: () => const ExperienceScreen()),
    GetPage(name: skills, page: () => const SkillsScreen()),
    GetPage(name: templates, page: () => const TemplateScreen()),
    GetPage(name: resumePreview, page: () => const ResumePreviewScreen()),
    GetPage(name: coverLetter, page: () => const CoverLetterScreen()),
    GetPage(name: settings, page: () => const SettingsScreen()),
  ];
}