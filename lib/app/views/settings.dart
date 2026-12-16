// lib/app/views/settings/settings_screen.dart
import 'package:ai_resume_builder/app/controllers/settngs_controller.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();

    return Scaffold(  
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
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
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Theme Toggle
               
                
                const SizedBox(height: 50),
                
                // Data Management
                GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildSettingItem(
                        icon: Icons.upload_file,
                        title: 'Export Data',
                        subtitle: 'Export all your data as JSON',
                        onTap: controller.exportData,
                      ),
                      const Divider(color: Colors.white24),
                      _buildSettingItem(
                        icon: Icons.download_sharp,
                        title: 'Import Data',
                        subtitle: 'Import data from JSON file',
                        onTap: controller.importData,
                      ),
                      const Divider(color: Colors.white24),
                      _buildSettingItem(
                        icon: Icons.delete_forever,
                        title: 'Delete All Data',
                        subtitle: 'Permanently delete all your data',
                        onTap: controller.deleteAllData,
                        isDanger: true,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // About
                GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildSettingItem(
                        icon: Icons.info,
                        title: 'About',
                        subtitle: 'AI Resume Builder v1.0.0',
                        onTap: () {
                          Get.dialog(
                            Dialog(
                              backgroundColor: Colors.transparent,
                              child: GlassCard(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.description, size: 64, color: Colors.white),
                                    const SizedBox(height: 16),
                                    Text(
                                      'AI Resume Builder',
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Version 2.2.1',
                                      style: GoogleFonts.inter(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Build professional resumes with AI',
                                      style: GoogleFonts.inter(
                                        color: Colors.white60,
                                        fontSize: 12,
                                    
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    GlassButton(
                                      text: 'Close',
                                      onPressed: () => Get.back(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDanger = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: isDanger ? Colors.red : Colors.white70),
      title: Text(
        title,
        style: GoogleFonts.inter(
          color: isDanger ? Colors.red : Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.inter(
          color: isDanger ? Colors.red.shade300 : Colors.white60,
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: isDanger ? Colors.red : Colors.white30,
        size: 16,
      ),
      onTap: onTap,
    );
  }
}