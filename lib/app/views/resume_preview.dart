// lib/app/views/resume/resume_preview.dart
import 'dart:io';
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/controllers/resume_controller.dart';
import 'package:ai_resume_builder/app/controllers/template_controller.dart';
import 'package:ai_resume_builder/app/services/template_factory.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/views/pdf_export_screen.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ResumePreviewScreen extends StatelessWidget {
  const ResumePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resumeController = Get.find<ResumeController>();
    final profileController = Get.find<ProfileController>();
    final templateController = Get.find<TemplateController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Resume Preview',
          style: GoogleFonts.inter(
            color: Colors.black, 
            fontWeight: FontWeight.bold, 
            fontSize: 18
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.color_lens, color: Colors.black),
            onPressed: () => _showThemeSelector(context),
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: resumeController.shareResume,
          ),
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
          child: Column(
            children: [
              // Resume Preview with Live Editing
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GlassCard(
                    padding: const EdgeInsets.all(0),
                    child: Obx(() => _buildLiveResumePreview(
                      profileController,
                      templateController,
                    )),
                  ),
                ),
              ),
              
              // Action Buttons
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: GlassButton(
                        text: 'Generate PDF',
                        icon: Icons.picture_as_pdf,
                        onPressed: resumeController.isGenerating.value 
                          ? null 
                          : () => Get.to(() => const PdfExportScreen()),
                        isLoading: resumeController.isGenerating.value,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlassButton(
                        text: 'Edit',
                        icon: Icons.edit,
                        onPressed: () => _showEditOptions(context),
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build Live Resume Preview with Template Integration
  Widget _buildLiveResumePreview(
    ProfileController profileController,
    TemplateController templateController,
  ) {
    final template = templateController.getSelectedTemplate();
    final templateData = template != null 
        ? TemplateFactory.getTemplateData(template)
        : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Template Style Preview
          if (templateData != null)
            Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: templateData.colors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    color: templateData.colors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Template: ${template?.name ?? 'Default'}',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: templateData.colors.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      template?.category ?? '',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          
          // Header with Profile Image and Template Colors
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: templateData?.colors.primary ?? Colors.blue.shade800,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                // Profile Image
                _buildProfileImage(profileController),
                const SizedBox(width: 16),
                // Name and Title
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profileController.profile.value.name.isEmpty 
                            ? 'Your Name' 
                            : profileController.profile.value.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: templateData?.colors.secondary ?? Colors.white,
                          fontFamily: templateData?.fonts.heading,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profileController.profile.value.profession.isEmpty 
                            ? 'Your Profession' 
                            : profileController.profile.value.profession,
                        style: TextStyle(
                          fontSize: 14,
                          color: (templateData?.colors.secondary ?? Colors.white).withOpacity(0.8),
                          fontFamily: templateData?.fonts.body,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          if (profileController.profile.value.email.isNotEmpty)
                            _buildInfoChip(
                              '✉ ${profileController.profile.value.email}',
                              templateData?.colors.secondary ?? Colors.white,
                            ),
                          if (profileController.profile.value.phone.isNotEmpty)
                            _buildInfoChip(
                              '📱 ${profileController.profile.value.phone}',
                              templateData?.colors.secondary ?? Colors.white,
                            ),
                          if (profileController.profile.value.address.isNotEmpty)
                            _buildInfoChip(
                              '📍 ${profileController.profile.value.address}',
                              templateData?.colors.secondary ?? Colors.white,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // About Section
          if (profileController.profile.value.about.isNotEmpty) ...[
            _buildContentSection(
              'About',
              profileController.profile.value.about,
              templateData,
            ),
            const SizedBox(height: 12),
          ],
          
          // Experience Section
          if (profileController.experienceList.isNotEmpty) ...[
            _buildExperienceSection(profileController, templateData),
            const SizedBox(height: 12),
          ],
          
          // Education Section
          if (profileController.educationList.isNotEmpty) ...[
            _buildEducationSection(profileController, templateData),
            const SizedBox(height: 12),
          ],
          
          // Skills Section
          if (profileController.skillList.isNotEmpty) ...[
            _buildSkillsSection(profileController, templateData),
          ],
          
          // Projects Section (if available)
          if (profileController.projectList.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildProjectsSection(profileController, templateData),
          ],
          
          // Certificates Section (if available)
          if (profileController.certificateList.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildCertificatesSection(profileController, templateData),
          ],
          
          // Languages Section (if available)
          if (profileController.languageList.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildLanguagesSection(profileController, templateData),
          ],
        ],
      ),
    );
  }

  /// Build Profile Image Widget
  Widget _buildProfileImage(ProfileController controller) {
    final imagePath = controller.profileImagePath.value;
    
    if (imagePath.isNotEmpty) {
      final file = File(imagePath);
      if (file.existsSync()) {
        return ClipOval(
          child: Image.file(
            file,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildDefaultAvatar();
            },
          ),
        );
      }
    }
    return _buildDefaultAvatar();
  }

  Widget _buildDefaultAvatar() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.person,
        size: 35,
        color: Colors.grey,
      ),
    );
  }

  /// Build Info Chip
  Widget _buildInfoChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 10,
          color: color,
        ),
      ),
    );
  }

  /// Build Content Section
  Widget _buildContentSection(String title, String content, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          content,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white70,
            fontFamily: templateData?.fonts.body,
          ),
        ),
      ],
    );
  }

  /// Build Experience Section
  Widget _buildExperienceSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Experience',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...controller.experienceList.map((exp) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      exp.role,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.white,
                        fontFamily: templateData?.fonts.heading,
                      ),
                    ),
                  ),
                  Text(
                    '${exp.startDate} - ${exp.isCurrent ? 'Present' : exp.endDate}',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white60,
                      fontFamily: templateData?.fonts.body,
                    ),
                  ),
                ],
              ),
              Text(
                '${exp.company} - ${exp.location}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontFamily: templateData?.fonts.body,
                ),
              ),
              if (exp.description.isNotEmpty)
                Text(
                  exp.description,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white60,
                    fontFamily: templateData?.fonts.body,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        )),
      ],
    );
  }

  /// Build Education Section
  Widget _buildEducationSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Education',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...controller.educationList.map((edu) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      edu.degree,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.white,
                        fontFamily: templateData?.fonts.heading,
                      ),
                    ),
                  ),
                  Text(
                    '${edu.startDate} - ${edu.endDate}',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white60,
                      fontFamily: templateData?.fonts.body,
                    ),
                  ),
                ],
              ),
              Text(
                edu.university,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontFamily: templateData?.fonts.body,
                ),
              ),
              if (edu.cgpa.isNotEmpty)
                Text(
                  'CGPA: ${edu.cgpa}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white60,
                    fontFamily: templateData?.fonts.body,
                  ),
                ),
            ],
          ),
        )),
      ],
    );
  }

  /// Build Skills Section
  Widget _buildSkillsSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Skills',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: controller.skillList.map((skill) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (templateData?.colors.primary ?? Colors.blue).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: (templateData?.colors.primary ?? Colors.blue).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    skill.name,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      fontFamily: templateData?.fonts.body,
                    ),
                  ),
                  const SizedBox(width: 4),
                  ...List.generate(skill.level, (index) => Icon(
                    Icons.star,
                    color: Colors.yellow,
                    size: 10,
                  )),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  /// Build Projects Section
  Widget _buildProjectsSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Projects',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...controller.projectList.take(3).map((project) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.white,
                  fontFamily: templateData?.fonts.heading,
                ),
              ),
              Text(
                'Tech: ${project.technology}',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white70,
                  fontFamily: templateData?.fonts.body,
                ),
              ),
              if (project.description.isNotEmpty)
                Text(
                  project.description,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white60,
                    fontFamily: templateData?.fonts.body,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        )),
        if (controller.projectList.length > 3)
          Text(
            '+${controller.projectList.length - 3} more projects',
            style: TextStyle(
              fontSize: 11,
              color: templateData?.colors.primary ?? Colors.white60,
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }

  /// Build Certificates Section
  Widget _buildCertificatesSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Certificates',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...controller.certificateList.take(3).map((cert) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              Icon(Icons.verified, color: Colors.green, size: 14),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${cert.name} - ${cert.organization}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white70,
                    fontFamily: templateData?.fonts.body,
                  ),
                ),
              ),
              Text(
                cert.date,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white60,
                  fontFamily: templateData?.fonts.body,
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  /// Build Languages Section
  Widget _buildLanguagesSection(ProfileController controller, TemplateData? templateData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: templateData?.colors.primary ?? Colors.white24,
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Languages',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: templateData?.colors.primary ?? Colors.white,
              fontFamily: templateData?.fonts.heading,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: controller.languageList.map((lang) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${lang.name} (${lang.proficiency})',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white70,
                  fontFamily: templateData?.fonts.body,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  /// Show Theme Selector
  void _showThemeSelector(BuildContext context) {
    final colors = [
      Colors.blue,
      Colors.purple,
      Colors.green,
      Colors.orange,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];

    Get.bottomSheet(
      GlassCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Theme Color',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: colors.map((color) {
                return GestureDetector(
                  onTap: () {
                    Get.back();
                    Get.snackbar(
                      'Theme Updated',
                      'Template color changed successfully',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: color == colors.first
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 20,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  /// Show Edit Options
  void _showEditOptions(BuildContext context) {
    Get.bottomSheet(
      GlassCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Edit Resume',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildEditOption(
              icon: Icons.edit,
              title: 'Edit Content',
              subtitle: 'Update your resume text',
              onTap: () {
                Get.back();
                Get.toNamed('/profile');
              },
            ),
            const SizedBox(height: 8),
            _buildEditOption(
              icon: Icons.style,
              title: 'Change Template',
              subtitle: 'Select a different template',
              onTap: () {
                Get.back();
                Get.toNamed('/templates');
              },
            ),
            const SizedBox(height: 8),
            _buildEditOption(
              icon: Icons.color_lens,
              title: 'Customize Colors',
              subtitle: 'Change template colors',
              onTap: () {
                Get.back();
                _showThemeSelector(context);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  /// Build Edit Option
  Widget _buildEditOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white30, size: 16),
          ],
        ),
      ),
    );
  }
}