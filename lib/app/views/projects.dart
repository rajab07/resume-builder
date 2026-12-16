// lib/app/views/profile/projects.dart
import 'package:ai_resume_builder/app/controllers/profile_controller.dart';
import 'package:ai_resume_builder/app/models/project_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:ai_resume_builder/app/widgets/glass_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddProjectDialog(context),backgroundColor: AppColors.primary,child:Icon(Icons.add),),
      appBar: AppBar(
        title: Text(
          'Projects',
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
            onPressed: () => _showAddProjectDialog(context),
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
          child: Obx(() => controller.projectList.isEmpty
            ? Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.folder, size: 64, color: Colors.white.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No Projects Added',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add your projects',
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
                itemCount: controller.projectList.length,
                itemBuilder: (context, index) {
                  final project = controller.projectList[index];
                  return _buildProjectCard(context, project, controller);
                },
              ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, ProjectModel project, ProfileController controller) {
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
                  project.title,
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
                    onPressed: () => _showEditProjectDialog(context, project, controller),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text('Delete Project'),
                          content: const Text('Are you sure you want to delete this project?'),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                controller.deleteProject(project.id);
                                Get.back();
                                Get.snackbar('Success', 'Project deleted successfully');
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
            'Tech: ${project.technology}',
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            project.description,
            style: GoogleFonts.inter(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
          if (project.githubLink.isNotEmpty || project.liveLink.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (project.githubLink.isNotEmpty)
                  _buildLinkChip('GitHub', project.githubLink),
                if (project.liveLink.isNotEmpty)
                  _buildLinkChip('Live Demo', project.liveLink),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLinkChip(String label, String link) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            label == 'GitHub' ? Icons.code : Icons.link,
            size: 12,
            color: Colors.white70,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddProjectDialog(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController();
    final techCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final githubCtrl = TextEditingController();
    final liveCtrl = TextEditingController();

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
                    'Add Project',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: titleCtrl,
                    label: 'Project Title',
                    hint: 'Project name',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: techCtrl,
                    label: 'Technology Used',
                    hint: 'e.g., Flutter, Firebase',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: descCtrl,
                    label: 'Description',
                    hint: 'Project description',
                    maxLines: 3,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: githubCtrl,
                    label: 'GitHub Link',
                    hint: 'https://github.com/...',
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: liveCtrl,
                    label: 'Live Demo Link',
                    hint: 'https://...',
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
                              controller.addProject(
                                ProjectModel(
                                  title: titleCtrl.text,
                                  technology: techCtrl.text,
                                  description: descCtrl.text,
                                  githubLink: githubCtrl.text,
                                  liveLink: liveCtrl.text,
                                ),
                              );
                              Get.back();
                              Get.snackbar('Success', 'Project added successfully');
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

  void _showEditProjectDialog(
    BuildContext context, 
    ProjectModel project, 
    ProfileController controller
  ) {
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController(text: project.title);
    final techCtrl = TextEditingController(text: project.technology);
    final descCtrl = TextEditingController(text: project.description);
    final githubCtrl = TextEditingController(text: project.githubLink);
    final liveCtrl = TextEditingController(text: project.liveLink);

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
                    'Edit Project',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassTextField(
                    controller: titleCtrl,
                    label: 'Project Title',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: techCtrl,
                    label: 'Technology Used',
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: descCtrl,
                    label: 'Description',
                    maxLines: 3,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: githubCtrl,
                    label: 'GitHub Link',
                  ),
                  const SizedBox(height: 12),
                  GlassTextField(
                    controller: liveCtrl,
                    label: 'Live Demo Link',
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
                              final updated = ProjectModel(
                                id: project.id,
                                title: titleCtrl.text,
                                technology: techCtrl.text,
                                description: descCtrl.text,
                                githubLink: githubCtrl.text,
                                liveLink: liveCtrl.text,
                              );
                              controller.updateProject(updated);
                              Get.back();
                              Get.snackbar('Success', 'Project updated successfully');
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