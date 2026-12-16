// lib/app/views/profile/certificates.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/models/certificate_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class CertificatesScreen extends StatelessWidget {
  const CertificatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddCertificateDialog(context),backgroundColor: AppColors.primary,child:Icon(Icons.add),),
      appBar: AppBar(
        title: Text(
          'Certificates',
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
            onPressed: () => _showAddCertificateDialog(context),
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
          child: Obx(() => controller.certificateList.isEmpty
            ? Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 64, color: Colors.white.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No Certificates Added',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add your certificates',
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
                itemCount: controller.certificateList.length,
                itemBuilder: (context, index) {
                  final certificate = controller.certificateList[index];
                  return _buildCertificateCard(context, certificate, controller);
                },
              ),
          ),
        ),
      ),
    );
  }

  Widget _buildCertificateCard(  BuildContext context,CertificateModel certificate, ProfileController controller) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.verified, color: Colors.green, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  certificate.name,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  certificate.organization,
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                Text(
                  certificate.date,
                  style: GoogleFonts.inter(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white70, size: 20),
                onPressed: () => _showEditCertificateDialog(context, certificate, controller),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                onPressed: () {
                  Get.dialog(
                    AlertDialog(
                      title: const Text('Delete Certificate'),
                      content: const Text('Are you sure you want to delete this certificate?'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            controller.deleteCertificate(certificate.id);
                            Get.back();
                            Get.snackbar('Success', 'Certificate deleted successfully');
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

  void _showAddCertificateDialog(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final orgCtrl = TextEditingController();
    final dateCtrl = TextEditingController();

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
                  'Add Certificate',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                GlassTextField(
                  controller: nameCtrl,
                  label: 'Certificate Name',
                  hint: 'Certificate title',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  controller: orgCtrl,
                  label: 'Organization',
                  hint: 'Issuing organization',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  controller: dateCtrl,
                  label: 'Date',
                  hint: 'YYYY-MM-DD',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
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
                            controller.addCertificate(
                              CertificateModel(
                                name: nameCtrl.text,
                                organization: orgCtrl.text,
                                date: dateCtrl.text,
                              ),
                            );
                            Get.back();
                            Get.snackbar('Success', 'Certificate added successfully');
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

  void _showEditCertificateDialog(
    BuildContext context, 
    CertificateModel certificate, 
    ProfileController controller
  ) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: certificate.name);
    final orgCtrl = TextEditingController(text: certificate.organization);
    final dateCtrl = TextEditingController(text: certificate.date);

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
                  'Edit Certificate',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                GlassTextField(
                  controller: nameCtrl,
                  label: 'Certificate Name',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  controller: orgCtrl,
                  label: 'Organization',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null, 
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  controller: dateCtrl,
                  label: 'Date',
                  validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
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
                            final updated = CertificateModel(
                              id: certificate.id,
                              name: nameCtrl.text,
                              organization: orgCtrl.text,
                              date: dateCtrl.text,
                            );
                            controller.updateCertificate(updated);
                            Get.back();
                            Get.snackbar('Success', 'Certificate updated successfully');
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