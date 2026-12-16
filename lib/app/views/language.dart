// lib/app/views/profile/languages.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/models/language_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class LanguagesScreen extends StatelessWidget {
  const LanguagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddLanguageDialog(context),backgroundColor: AppColors.primary,child:Icon(Icons.add),),
      appBar: AppBar(
        title: Text(
          'Languages',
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
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: () => _showAddLanguageDialog(context),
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
          child: Obx(() => controller.languageList.isEmpty
            ? Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.translate, size: 64, color: Colors.white.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No Languages Added',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add your languages',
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
                itemCount: controller.languageList.length,
                itemBuilder: (context, index) {
                  final language = controller.languageList[index];
                  return _buildLanguageCard(context, language, controller);
                },
              ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard(BuildContext context,   LanguageModel language, ProfileController controller) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              language.name[0].toUpperCase(),
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  language.name,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getProficiencyColor(language.proficiency).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    language.proficiency,
                    style: GoogleFonts.inter(
                      color: _getProficiencyColor(language.proficiency),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white70, size: 20),
                onPressed: () => _showEditLanguageDialog(context, language, controller),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                onPressed: () {
                  Get.dialog(
                    AlertDialog(
                      title: const Text('Delete Language'),
                      content: const Text('Are you sure you want to delete this language?'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            controller.deleteLanguage(language.id);
                            Get.back();
                            Get.snackbar('Success', 'Language deleted successfully');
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
    );
  }

  Color _getProficiencyColor(String proficiency) {
    switch (proficiency) {
      case 'Native':
        return Colors.green;
      case 'Fluent':
        return Colors.blue;
      case 'Intermediate':
        return Colors.orange;
      case 'Beginner':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showAddLanguageDialog(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final proficiency = 'Intermediate'.obs;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Add Language',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                GlassTextField(
                  controller: nameCtrl,
                  label: 'Language Name',
                  hint: 'e.g., English, Spanish',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                Text(
                  'Proficiency Level',
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => Wrap(
                  spacing: 8,
                  children: ['Beginner', 'Intermediate', 'Fluent', 'Native'].map((level) {
                    final isSelected = proficiency.value == level;
                    return GestureDetector(
                      onTap: () => proficiency.value = level,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? Colors.white : Colors.white30,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          level,
                          style: GoogleFonts.inter(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontSize: 14,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                )),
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
                            controller.addLanguage(
                              LanguageModel(
                                name: nameCtrl.text,
                                proficiency: proficiency.value,
                              ),
                            );
                            Get.back();
                            Get.snackbar('Success', 'Language added successfully');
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
    );
  }

  void _showEditLanguageDialog(
    BuildContext context, 
    LanguageModel language, 
    ProfileController controller
  ) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: language.name);
    final proficiency = language.proficiency.obs;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Edit Language',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                GlassTextField(
                  controller: nameCtrl,
                  label: 'Language Name',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                Text(
                  'Proficiency Level',
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => Wrap(
                  spacing: 8,
                  children: ['Beginner', 'Intermediate', 'Fluent', 'Native'].map((level) {
                    final isSelected = proficiency.value == level;
                    return GestureDetector(
                      onTap: () => proficiency.value = level,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? Colors.white : Colors.white30,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          level,
                          style: GoogleFonts.inter(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontSize: 14,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                )),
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
                            final updated = LanguageModel(
                              id: language.id,
                              name: nameCtrl.text,
                              proficiency: proficiency.value,
                            );
                            controller.updateLanguage(updated);
                            Get.back();
                            Get.snackbar('Success', 'Language updated successfully');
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
    );
  }
}