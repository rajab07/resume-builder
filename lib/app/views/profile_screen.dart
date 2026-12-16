// lib/app/views/profile/profile_screen.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/views/language.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'personal_info.dart';
import 'education.dart';
import 'experience.dart';
import 'skills.dart';
import 'projects.dart';
import 'certificates.dart';
import 'templates.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Profile',
          style: GoogleFonts.inter(color: Colors.black),
        ),
   
    
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              controller.isProfileComplete.value 
                ? Icons.check_circle 
                : Icons.warning,
              color: controller.isProfileComplete.value 
                ? Colors.green 
                : Colors.orange,
            ),
            onPressed: () {
              Get.snackbar(
                'Profile Status',
                controller.isProfileComplete.value 
                  ? 'Your profile is complete! You can generate a resume.' 
                  : 'Please complete all sections to generate a resume.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          )),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Profile Completion Progress
                Obx(() => GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Profile Completion',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${controller.getCompletionPercentage()}%',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: controller.getCompletionPercentage() / 100,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.green,
                        ),
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 16),
                
                // Profile Sections
                Expanded(
                  child: ListView(
                    children: [
                      _buildSectionTile(
                        icon: Icons.person,
                        title: 'Personal Information',
                        subtitle: 'Name, Email, Phone, etc.',
                        onTap: () => Get.to(() =>  PersonalInfoScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.school,
                        title: 'Education',
                        subtitle: '${controller.educationList.length} entries',
                        onTap: () => Get.to(() => const EducationScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.work,
                        title: 'Experience',
                        subtitle: '${controller.experienceList.length} entries',
                        onTap: () => Get.to(() => const ExperienceScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.star,
                        title: 'Skills',
                        subtitle: '${controller.skillList.length} skills',
                        onTap: () => Get.to(() => const SkillsScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.folder,
                        title: 'Projects',
                        subtitle: '${controller.projectList.length} projects',
                        onTap: () => Get.to(() => const ProjectsScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.verified,
                        title: 'Certificates',
                        subtitle: '${controller.certificateList.length} certificates',
                        onTap: () => Get.to(() => const CertificatesScreen()),
                      ),
                      _buildSectionTile(
                        icon: Icons.translate,
                        title: 'Languages',
                        subtitle: '${controller.languageList.length} languages',
                        onTap: () => Get.to(() => const LanguagesScreen()),
                      ),
                    ],
                  ),
                ),
                
                // Generate Resume Button
                Obx(() => GlassButton(
                  text: 'Generate Resume',
                  icon: Icons.picture_as_pdf,
                  onPressed: controller.isProfileComplete.value 
                    ? () {
                        Get.to(() => const TemplateScreen());
                      }
                    : null,
                )),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
        ],
      ),
    );
  }
}