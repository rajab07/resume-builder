// lib/app/views/profile/personal_info.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Personal Information',
          style: GoogleFonts.inter(color: Colors.black),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: GlassCard(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    // Profile Image Picker with Upload
                    Obx(() => Column(
                      children: [
                        GestureDetector(
                          onTap: () => _showImagePickerOptions(controller),
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 55,
                                backgroundColor: Colors.white.withOpacity(0.2),
                                backgroundImage: controller.profileImagePath.value.isNotEmpty
                                    ? FileImage(File(controller.profileImagePath.value))
                                    : null,
                                child: controller.profileImagePath.value.isEmpty
                                    ? const Icon(Icons.camera_alt, color: Colors.white, size: 35)
                                    : null,
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (controller.profileImagePath.value.isNotEmpty)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Image saved',
                                style: GoogleFonts.inter(
                                  color: Colors.green,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 14,
                              ),
                            ],
                          ),
                      ],
                    )),
                    const SizedBox(height: 20),

                    // Name Field
                    GlassTextField(
                      controller: controller.nameController,
                      label: 'Full Name',
                      hint: 'Enter your full name',
                      prefixIcon: Icons.person,
                      onChanged: (value) =>
                          controller.updateProfileField('name', value),
                    ),
                    const SizedBox(height: 12),

                    // Profession Field
                    GlassTextField(
                      controller: controller.professionController,
                      label: 'Profession',
                      hint: 'e.g., Flutter Developer',
                      prefixIcon: Icons.work,
                      onChanged: (value) =>
                          controller.updateProfileField('profession', value),
                    ),
                    const SizedBox(height: 12),

                    // Email Field
                    GlassTextField(
                      controller: controller.emailController,
                      label: 'Email',
                      hint: 'Enter your email',
                      prefixIcon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Email is required';
                        if (!GetUtils.isEmail(value!)) return 'Enter valid email';
                        return null;
                      },
                      onChanged: (value) => controller.updateProfileField('email', value),
                    ),
                    const SizedBox(height: 12),

                    // Phone Field
                    GlassTextField(
                      controller: controller.phoneController,
                      label: 'Phone',
                      hint: 'Enter your phone number',
                      prefixIcon: Icons.phone,
                      keyboardType: TextInputType.phone,
                      validator: (value) => value?.isEmpty ?? true ? 'Phone is required' : null,
                      onChanged: (value) => controller.updateProfileField('phone', value),
                    ),
                    const SizedBox(height: 12),

                    // Address Field
                    GlassTextField(
                      controller: controller.addressController,
                      label: 'Address',
                      hint: 'Enter your address',
                      prefixIcon: Icons.location_on,
                      onChanged: (value) => controller.updateProfileField('address', value),
                    ),
                    const SizedBox(height: 12),

                    // Website Field
                    GlassTextField(
                      controller: controller.websiteController,
                      label: 'Website',
                      hint: 'Enter your website URL',
                      prefixIcon: Icons.language,
                      onChanged: (value) => controller.updateProfileField('website', value),
                    ),
                    const SizedBox(height: 12),

                    // LinkedIn Field
                    GlassTextField(
                      controller: controller.linkedinController,
                      label: 'LinkedIn',
                      hint: 'Enter your LinkedIn URL',
                      prefixIcon: Icons.link,
                      onChanged: (value) => controller.updateProfileField('linkedin', value),
                    ),
                    const SizedBox(height: 12),

                    // GitHub Field
                    GlassTextField(
                      controller: controller.githubController,
                      label: 'GitHub',
                      hint: 'Enter your GitHub URL',
                      prefixIcon: Icons.code,
                      onChanged: (value) => controller.updateProfileField('github', value),
                    ),
                    const SizedBox(height: 12),

                    // About Field
                    GlassTextField(
                      controller: controller.aboutController,
                      label: 'About Me',
                      hint: 'Tell us about yourself',
                      prefixIcon: Icons.description,
                      maxLines: 4,
                      onChanged: (value) => controller.updateProfileField('about', value),
                    ),
                    const SizedBox(height: 20),

                    // Save Button
                    GlassButton(
                      text: 'Save Information',
                      onPressed: () {
                        if (formKey.currentState?.validate() ?? false) {
                          controller.saveProfile();
                          Get.back();
                          Get.snackbar(
                            'Success',
                            'Profile saved successfully',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Show image picker options
  void _showImagePickerOptions(ProfileController controller) {
    Get.bottomSheet(
      GlassCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Profile Image',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageOption(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () {
                    Get.back();
                    _pickImage(controller, ImageSource.gallery);
                  },
                ),
                _buildImageOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () {
                    Get.back();
                    _pickImage(controller, ImageSource.camera);
                  },
                ),
                if (controller.profileImagePath.value.isNotEmpty)
                  _buildImageOption(
                    icon: Icons.delete,
                    label: 'Remove',
                    color: Colors.red,
                    onTap: () {
                      Get.back();
                      _removeImage(controller);
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Build image option button
  Widget _buildImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (color ?? Colors.white).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color ?? Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              color: color ?? Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  /// Pick image from gallery or camera - FIXED
  Future<void> _pickImage(ProfileController controller, ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );

      if (image != null) {
        // Show loading indicator with timeout
        final loadingId = Get.dialog(
          const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
          barrierDismissible: false,
        );

        // Upload and save image with timeout
        try {
          await controller.uploadProfileImage(image.path).timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Image upload timed out');
            },
          );
        } catch (e) {
          // Close loading dialog
          Get.back();
          rethrow;
        }

        // Close loading dialog
        Get.back();
        
        // Show success message
        Get.snackbar(
          'Success',
          'Profile image updated successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      // Close loading dialog if still open
      try {
        Get.back();
      } catch (_) {}
      
      Get.snackbar(
        'Error',
        'Failed to pick image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }

  /// Remove profile image
  void _removeImage(ProfileController controller) {
    Get.dialog(
      AlertDialog(
        title: const Text('Remove Image'),
        content: const Text('Are you sure you want to remove your profile image?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              controller.updateProfileField('profileImage', '');
              Get.back();
              Get.snackbar(
                'Success',
                'Profile image removed',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Remove', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}