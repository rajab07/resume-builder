// lib/app/controllers/cover_letter_controller.dart
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../services/ai_service.dart';
import 'package:flutter/material.dart';
class CoverLetterController extends GetxController {
  final AIService aiService = Get.find<AIService>();
  final companyController = TextEditingController();
final jobTitleController = TextEditingController();
final skillsController = TextEditingController();
final experienceController = TextEditingController();

@override
void onInit() {
  super.onInit();

  companyController.addListener(() {
    company.value = companyController.text;
  });

  jobTitleController.addListener(() {
    jobTitle.value = jobTitleController.text;
  });

  skillsController.addListener(() {
    skills.value = skillsController.text;
  });

  experienceController.addListener(() {
    experience.value = experienceController.text;
  });
}

@override
void onClose() {
  companyController.dispose();
  jobTitleController.dispose();
  skillsController.dispose();
  experienceController.dispose();
  super.onClose();
}
  // Form fields
  final company = ''.obs;
  final jobTitle = ''.obs;
  final skills = ''.obs;
  final experience = ''.obs;
  final coverLetter = ''.obs;
  final isGenerating = false.obs;

  /// Generate cover letter using AI service
  Future<void> generateCoverLetter() async {
    if (company.value.isEmpty || jobTitle.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter company name and job title',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isGenerating.value = true;
      
      final letter = await aiService.generateCoverLetter(
        company: company.value,
        jobTitle: jobTitle.value,
        skills: skills.value,
        experience: experience.value,
      );
      
      coverLetter.value = letter;
      
      Get.snackbar(
        'Success',
        'Cover letter generated successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to generate cover letter: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isGenerating.value = false;
    }
  }

  /// Clear all form fields
  void clearForm() {
    company.value = '';
    jobTitle.value = '';
    skills.value = '';
    experience.value = '';
    coverLetter.value = '';
  }

  /// Copy cover letter to clipboard
  void copyToClipboard() async {
    if (coverLetter.value.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: coverLetter.value));
      Get.snackbar(
        'Success',
        'Cover letter copied to clipboard!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Share cover letter
  void shareCoverLetter() {
    if (coverLetter.value.isNotEmpty) {
      // Implementation would use share_plus package
      Get.snackbar(
        'Info',
        'Share functionality would be implemented here',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}