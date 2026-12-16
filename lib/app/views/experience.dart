// lib/app/views/profile/experience.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/models/experience_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddExperienceDialog(context),backgroundColor: AppColors.primary,child:Icon(Icons.add),),
      appBar: AppBar(
        title: Text(
          'Experience',
          style: GoogleFonts.inter(color: Colors.black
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
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: () => _showAddExperienceDialog(context),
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
          child: Obx(() => controller.experienceList.isEmpty
            ? Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.work, size: 64, color: Colors.white.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No Experience Added',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add your work experience',
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.experienceList.length,
                itemBuilder: (context, index) {
                  final experience = controller.experienceList[index];
                  return _buildExperienceCard(context, experience, controller);
                },
              ),
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceCard(BuildContext context, ExperienceModel experience, ProfileController controller) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  experience.role,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white70, size: 20),
                    onPressed: () => _showEditExperienceDialog(context, experience, controller),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text('Delete Experience'),
                          content: const Text('Are you sure you want to delete this experience?'),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                controller.deleteExperience(experience.id);
                                Get.back();
                                Get.snackbar('Success', 'Experience deleted successfully');
                              },
                              child: const Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          Text(
            experience.company,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.location_on, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                experience.location,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.date_range, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                '${experience.startDate} - ${experience.isCurrent ? 'Present' : experience.endDate}',
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          if (experience.description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              experience.description,
              style: GoogleFonts.inter(
                color: Colors.white60,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showAddExperienceDialog(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();
    final companyCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    final startDateCtrl = TextEditingController();
    final endDateCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final isCurrent = false.obs;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Add Experience',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: companyCtrl,
                    label: 'Company',
                    hint: 'Company name',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: roleCtrl,
                    label: 'Role',
                    hint: 'Your position',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: locationCtrl,
                    label: 'Location',
                    hint: 'City, Country',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GlassTextField(
                          controller: startDateCtrl,
                          label: 'Start Date',
                          hint: 'YYYY-MM-DD',
                          validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassTextField(
                          controller: endDateCtrl,
                          label: 'End Date',
                          hint: 'YYYY-MM-DD',
                          enabled: !isCurrent.value,
                          validator: (v) => isCurrent.value ? null : (v?.isEmpty ?? true ? 'Required' : null),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() => Row(
                    children: [
                      Checkbox(
                        value: isCurrent.value,
                        onChanged: (v) => isCurrent.value = v ?? false,
                        activeColor: Colors.white,
                      ),
                      Text(
                        'Currently working here',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  )),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: descCtrl,
                    label: 'Description',
                    hint: 'Your responsibilities and achievements',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: GlassButton(
                          text: 'Cancel',
                          onPressed: () => Get.back(),
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlassButton(
                          text: 'Add',
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              controller.addExperience(
                                ExperienceModel(
                                  company: companyCtrl.text,
                                  role: roleCtrl.text,
                                  location: locationCtrl.text,
                                  startDate: startDateCtrl.text,
                                  endDate: isCurrent.value ? 'Present' : endDateCtrl.text,
                                  description: descCtrl.text,
                                  isCurrent: isCurrent.value,
                                ),
                              );
                              Get.back();
                              Get.snackbar('Success', 'Experience added successfully');
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showEditExperienceDialog(
    BuildContext context, 
    ExperienceModel experience, 
    ProfileController controller
  ) {
    final formKey = GlobalKey<FormState>();
    final companyCtrl = TextEditingController(text: experience.company);
    final roleCtrl = TextEditingController(text: experience.role);
    final locationCtrl = TextEditingController(text: experience.location);
    final startDateCtrl = TextEditingController(text: experience.startDate);
    final endDateCtrl = TextEditingController(text: experience.endDate);
    final descCtrl = TextEditingController(text: experience.description);
    final isCurrent = experience.isCurrent.obs;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Edit Experience',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: companyCtrl,
                    label: 'Company',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: roleCtrl,
                    label: 'Role',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: locationCtrl,
                    label: 'Location',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GlassTextField(
                          controller: startDateCtrl,
                          label: 'Start Date',
                          validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassTextField(
                          controller: endDateCtrl,
                          label: 'End Date',
                          enabled: !isCurrent.value,
                          validator: (v) => isCurrent.value ? null : (v?.isEmpty ?? true ? 'Required' : null),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() => Row(
                    children: [
                      Checkbox(
                        value: isCurrent.value,
                        onChanged: (v) => {
                          isCurrent.value = v ?? false,
                          if (v ?? false) endDateCtrl.text = 'Present'
                        },
                        activeColor: Colors.white,
                      ),
                      Text(
                        'Currently working here',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  )),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: descCtrl,
                    label: 'Description',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: GlassButton(
                          text: 'Cancel',
                          onPressed: () => Get.back(),
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlassButton(
                          text: 'Update',
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              final updated = ExperienceModel(
                                id: experience.id,
                                company: companyCtrl.text,
                                role: roleCtrl.text,
                                location: locationCtrl.text,
                                startDate: startDateCtrl.text,
                                endDate: isCurrent.value ? 'Present' : endDateCtrl.text,
                                description: descCtrl.text,
                                isCurrent: isCurrent.value,
                              );
                              controller.updateExperience(updated);
                              Get.back();
                              Get.snackbar('Success', 'Experience updated successfully');
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}