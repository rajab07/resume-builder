// lib/app/views/cover_letter/cover_letter_screen.dart
import 'package:ai_resume_builder/app/controllers/cover_leter_controller.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class CoverLetterScreen extends StatelessWidget {
  const CoverLetterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoverLetterController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Generate Cover Letter',
          style: GoogleFonts.inter(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all, color: Colors.black),
            onPressed: controller.clearForm,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Input Form
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'Enter Job Details',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GlassTextField(
                        controller: controller.companyController,
                        label: 'Company Name',
                        hint: 'e.g., Google',
                        prefixIcon: Icons.business,
                        onChanged: (value) => controller.company.value = value, 
                      ),
                      const SizedBox(height: 12),
                    GlassTextField(
                         controller: controller.jobTitleController,
                        label: 'Job Title',
                        hint: 'e.g., Flutter Developer',
                        prefixIcon: Icons.work,
                        onChanged: (value) => controller.jobTitle.value = value, 
                      ),
                      const SizedBox(height: 12),
                     GlassTextField(
                        controller: controller.skillsController,
                        label: 'Key Skills',
                        hint: 'e.g., Flutter, Dart, Firebase',
                        prefixIcon: Icons.star,
                        maxLines: 2,
                        onChanged: (value) => controller.skills.value = value, 
                      ),
                      const SizedBox(height: 12),
                      GlassTextField(
                         controller: controller.experienceController,
                        label: 'Experience Summary',
                        hint: 'e.g., 5 years of mobile development',
                        prefixIcon: Icons.timeline,
                        maxLines: 2,
                        onChanged: (value) => controller.experience.value = value,
                      ),
                      const SizedBox(height: 20),
                    GlassButton(
                        text: controller.isGenerating.value ? 'Generating...' : 'Generate Cover Letter',
                        icon: Icons.auto_awesome,
                        onPressed: controller.isGenerating.value ? null : controller.generateCoverLetter,
                        isLoading: controller.isGenerating.value,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Generated Cover Letter
                Obx(() => controller.coverLetter.value.isNotEmpty
                  ? GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Generated Cover Letter',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.copy, color: Colors.white70),
                                    onPressed: controller.copyToClipboard,
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.share, color: Colors.white70),
                                    onPressed: controller.shareCoverLetter,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              controller.coverLetter.value,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.white70,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}