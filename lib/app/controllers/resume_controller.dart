// lib/app/controllers/resume_controller.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:get/get.dart';

import '../services/pdf_service.dart';
import '../controllers/profile_controller.dart';
import '../controllers/template_controller.dart';
import '../services/template_factory.dart';

class ResumeController extends GetxController {
 late final PdfService pdfService;
late final ProfileController profileController;
late final TemplateController templateController;

  /// Loading state for PDF generation
  final isGenerating = false.obs;

  /// Generated PDF file
  final generatedFile = Rx<File?>(null);

  /// UI preferences
  final isDarkTheme = false.obs;
  final fontSize = 12.0.obs;
  final selectedColor = ''.obs;

  @override
  void onInit() {
    super.onInit();
      pdfService = Get.find<PdfService>();
  profileController = Get.find<ProfileController>();
  templateController = Get.find<TemplateController>();
    loadPreferences();
  }

  /// Load saved settings (theme, font size, etc.)
  void loadPreferences() async {
    // TODO: load from storage if needed
  }

  // --------------------------------------------------------
  // CORE FUNCTION: GENERATE RESUME
  // --------------------------------------------------------
  Future<void> generateResume() async {
    if (isGenerating.value) return;

     try {
      isGenerating.value = true;
      
      // Get selected template
      final selectedTemplate = templateController.getSelectedTemplate();
      
      // Get template colors (simple)
      TemplateData? templateData;
      if (selectedTemplate != null) {
        templateData = TemplateFactory.getTemplateData(selectedTemplate);
        print('🎨 Using template: ${selectedTemplate.name}');
        print('   Primary: ${templateData.colors.primary}');
        print('   Secondary: ${templateData.colors.secondary}');
      }
      
      // Generate PDF with template colors
      final file = await pdfService.generateResume(
        profile: profileController.profile.value,
        education: profileController.educationList,
        experience: profileController.experienceList,
        skills: profileController.skillList,
        projects: profileController.projectList,
        certificates: profileController.certificateList,
        languages: profileController.languageList,
        templateId: templateController.selectedTemplateId.value,
        templateData: templateData,  // Pass template colors here
      );
      
      generatedFile.value = file;
      
      Get.snackbar(
        'Success',
        'Resume generated with ${selectedTemplate?.name ?? 'default'} template!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to generate resume: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isGenerating.value = false;
    }
  }
  // --------------------------------------------------------
  // AUTO GENERATE HELPER (IMPORTANT FIX)
  // --------------------------------------------------------
  Future<bool> ensureResumeGenerated() async {
    try {
      if (generatedFile.value != null &&
          await generatedFile.value!.exists()) {
        return true;
      }

      await generateResume();

      return generatedFile.value != null;
    } catch (_) {
      return false;
    }
  }

  // --------------------------------------------------------
  // SHARE PDF (AUTO GENERATE FIXED)
  // --------------------------------------------------------
  Future<void> shareResume() async {
    final ok = await ensureResumeGenerated();
    if (!ok) return;

    await pdfService.sharePdf(generatedFile.value!);
  }

  // --------------------------------------------------------
  // PRINT PDF (AUTO GENERATE FIXED)
  // --------------------------------------------------------
  Future<void> printResume() async {
    final ok = await ensureResumeGenerated();
    if (!ok) return;

    await pdfService.printPdf(generatedFile.value!);
  }

  // --------------------------------------------------------
  // DOWNLOAD PDF (AUTO GENERATE FIXED)
  // --------------------------------------------------------
 Future<void> downloadResume() async {
  final ok = await ensureResumeGenerated();
  if (!ok) return;

  try {
    final file = generatedFile.value!;
    final fileName = 'Resume_${DateTime.now().millisecondsSinceEpoch}.pdf';

    final savedPath = await FlutterFileDialog.saveFile(
      params: SaveFileDialogParams(
        sourceFilePath: file.path,
        fileName: fileName,
        mimeTypesFilter: ['application/pdf'],
      ),
    );

    if (savedPath == null) {
      Get.snackbar(
        'Cancelled',
        'Download cancelled',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    Get.snackbar(
      'Success',
      'PDF saved successfully',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    print("Saved at: $savedPath");
  } catch (e) {
    Get.snackbar(
      'Error',
      'Download failed: $e',
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}

  // --------------------------------------------------------
  // UI HELPERS
  // --------------------------------------------------------
  void toggleTheme() {
    isDarkTheme.toggle();
  }

  void updateFontSize(double size) {
    fontSize.value = size;
  }

  // --------------------------------------------------------
  // LOADING UI
  // --------------------------------------------------------
  void _showLoading() {
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );
  }

  void _hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}