// lib/app/views/profile/education.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/models/education_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddEducationDialog(context),backgroundColor: AppColors.primary,child:Icon(Icons.add),),
      appBar: AppBar(
        title: Text(
          'Education',
          style: GoogleFonts.inter(color: Colors.black),
        ),
      
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: () => _showAddEducationDialog(context),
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
          child: Obx(() => controller.educationList.isEmpty
            ? Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.school, size: 64, color: Colors.white.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No Education Added',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add your education',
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
                itemCount: controller.educationList.length,
                itemBuilder: (context, index) {
                  final education = controller.educationList[index];
                  return _buildEducationCard(context, education, controller);
                },
              ),
          ),
        ),
      ),
    );
  }

  Widget _buildEducationCard(  BuildContext context,EducationModel education, ProfileController controller) {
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
                  education.degree,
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
                    onPressed: () => _showEditEducationDialog(context, education, controller),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text('Delete Education'),
                          content: const Text('Are you sure you want to delete this education?'),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                controller.deleteEducation(education.id);
                                Get.back();
                                Get.snackbar('Success', 'Education deleted successfully');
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
            education.university,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.date_range, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                '${education.startDate} - ${education.endDate}',
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              if (education.cgpa.isNotEmpty) ...[
                const SizedBox(width: 12),
                Icon(Icons.star, size: 14, color: Colors.white70),
                const SizedBox(width: 4),
                Text(
                  'CGPA: ${education.cgpa}',
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
          if (education.description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              education.description,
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

  void _showAddEducationDialog(BuildContext context) {
    
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();
    final degreeCtrl = TextEditingController();
    final universityCtrl = TextEditingController();
    final startDateCtrl = TextEditingController();
    final endDateCtrl = TextEditingController();
    final cgpaCtrl = TextEditingController();
    final descCtrl = TextEditingController();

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
                    'Add Education',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: degreeCtrl,
                    label: 'Degree',
                    hint: 'e.g., B.Sc. Computer Science',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: universityCtrl,
                    label: 'University',
                    hint: 'University name',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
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
                          validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: cgpaCtrl,
                    label: 'CGPA',
                    hint: 'e.g., 3.5',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: descCtrl,
                    label: 'Description',
                    hint: 'Additional details',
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
                              controller.addEducation(
                                EducationModel(
                                  degree: degreeCtrl.text,
                                  university: universityCtrl.text,
                                  startDate: startDateCtrl.text,
                                  endDate: endDateCtrl.text,
                                  cgpa: cgpaCtrl.text,
                                  description: descCtrl.text,
                                ),
                              );
                              Get.back();
                              Get.snackbar('Success', 'Education added successfully');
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

  void _showEditEducationDialog(
    BuildContext context, 
    EducationModel education, 
    ProfileController controller
  ) {
    final formKey = GlobalKey<FormState>();
    final degreeCtrl = TextEditingController(text: education.degree);
    final universityCtrl = TextEditingController(text: education.university);
    final startDateCtrl = TextEditingController(text: education.startDate);
    final endDateCtrl = TextEditingController(text: education.endDate);
    final cgpaCtrl = TextEditingController(text: education.cgpa);
    final descCtrl = TextEditingController(text: education.description);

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
                    'Edit Education',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: degreeCtrl,
                    label: 'Degree',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: universityCtrl,
                    label: 'University',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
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
                          validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: cgpaCtrl,
                    label: 'CGPA',
                    keyboardType: TextInputType.number,
                  ),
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
                              final updated = EducationModel(
                                id: education.id,
                                degree: degreeCtrl.text,
                                university: universityCtrl.text,
                                startDate: startDateCtrl.text,
                                endDate: endDateCtrl.text,
                                cgpa: cgpaCtrl.text,
                                description: descCtrl.text,
                              );
                              controller.updateEducation(updated);
                              Get.back();
                              Get.snackbar('Success', 'Education updated successfully');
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