
// lib/app/views/home/home_screen.dart
import 'package:ai_resume_builder/app/controllers/home_controller.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/views/personal_info.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    
    return Scaffold(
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
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello,',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          'Welcome Back!',
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(()=> const PersonalInfoScreen());
                      },
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 100),
                
                // Main Cards Grid
                Expanded(
                  child: GridView(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    children: [
                      _buildHomeCard(
                        icon: Icons.create,
                        title: 'Create Resume',
                        subtitle: 'Build your professional resume',
                        color: Colors.blue,
                        onTap: controller.navigateToProfile,
                      ),
                      _buildHomeCard(
                        icon: Icons.style,
                        title: 'Templates',
                        subtitle: '50+ modern templates',
                        color: Colors.purple,
                        onTap: controller.navigateToTemplates,
                      ),
                    
                      _buildHomeCard(
                        icon: Icons.description,
                        title: 'Cover Letter',
                        subtitle: 'AI-powered cover letter',
                        color: Colors.green,
                        onTap: controller.navigateToCoverLetter,
                      ),
                      _buildHomeCard(
                        icon: Icons.settings,
                        title: 'Settings',
                        subtitle: 'Customize your experience',
                        color: Colors.orange,
                        onTap: controller.navigateToSettings,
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
Widget _buildHomeCard({
  required IconData icon,
  required String title,
  required String subtitle,
  required Color color,
  required VoidCallback onTap,
}) {
  return GlassCard(
    onTap: onTap,
    padding: const EdgeInsets.all(12),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.25),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 26,
          ),
        ),

        const SizedBox(height: 10),

        /// ✅ FIX HERE (important)
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.visible,
          style: GoogleFonts.inter(
            fontSize: 14,   // slightly smaller fixes overflow
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(
            fontSize: 11,
            color: Colors.white70,
          ),
        ),
      ],
    ),
  );
}
}