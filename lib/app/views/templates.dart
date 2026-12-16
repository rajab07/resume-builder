// lib/app/views/templates/template_screen.dart
import 'package:ai_resume_builder/app/controllers/template_controller.dart';
import 'package:ai_resume_builder/app/models/template_model.dart';
import 'package:ai_resume_builder/app/utils/app_colors.dart';
import 'package:ai_resume_builder/app/views/templates/template_preview.dart';
import 'package:ai_resume_builder/app/widgets/glass_button.dart';
import 'package:ai_resume_builder/app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class TemplateScreen extends StatelessWidget {
  const TemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TemplateController>();

    return Scaffold(
      appBar: _buildAppBar(controller),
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
          child: Column(
            children: [
              SizedBox(height: 18),
              // Search Bar
              _buildSearchBar(controller),
              const SizedBox(height: 8),
              // Category Chips
              _buildCategoryChips(controller),
              const SizedBox(height: 8),
              // Template Count
              _buildTemplateCount(controller),
              const SizedBox(height: 8),
              // Templates Grid/List
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return _buildLoadingWidget();
                  }
                  if (controller.filteredTemplates.isEmpty) {
                    return _buildEmptyWidget();
                  }
                  return controller.isGridView.value
                      ? _buildGridView(controller)
                      : _buildListView(controller);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build App Bar
  PreferredSizeWidget _buildAppBar(TemplateController controller) {
    return AppBar(
      title: Text(
        'Resume Templates',
        style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Get.back(),
      ),
      actions: [
        // View toggle
        Obx(() => IconButton(
          icon: Icon(
            controller.isGridView.value ? Icons.view_list : Icons.grid_view,
            color: Colors.black,
          ),
          onPressed: controller.toggleViewMode,
        )),
        const SizedBox(width: 8),
      ],
    );
  }

  /// Build Search Bar
  Widget _buildSearchBar(TemplateController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                style: GoogleFonts.inter(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Search templates...',
                  hintStyle: GoogleFonts.inter(
                    color: Colors.black.withOpacity(0.5),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: controller.searchTemplates,
              ),
            ),
            Obx(() => controller.searchQuery.value.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.white),
                    onPressed: () {
                      controller.searchTemplates('');
                      // Clear the text field
                    },
                  )
                : const SizedBox()),
          ],
        ),
      ),
    );
  }

  /// Build Category Chips
  Widget _buildCategoryChips(TemplateController controller) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          final isSelected = controller.selectedCategory.value == category;
          final count = controller.getTemplateCount(category);
          
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _buildCategoryChip(
              category: category,
              count: count,
              isSelected: isSelected,
              onTap: () => controller.filterByCategory(category),
            ),
          );
        },
      )),
    );
  }

  /// Build Individual Category Chip
  Widget _buildCategoryChip({
    required String category,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? Colors.white.withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white30,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Text(
              category,
              style: GoogleFonts.inter(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            if (count > 0) ...[
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.3)
                      : Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  count.toString(),
                  style: GoogleFonts.inter(
                    color: isSelected ? Colors.white : Colors.white60,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Build Template Count
  Widget _buildTemplateCount(TemplateController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${controller.filteredTemplates.length} templates found',
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          Text(
            'Showing: ${controller.selectedCategory.value}',
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      )),
    );
  }

  /// Build Grid View
 Widget _buildGridView(TemplateController controller) {
  return Obx(() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.filteredTemplates.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.72, // important for stability
      ),
      itemBuilder: (context, index) {
        final template = controller.filteredTemplates[index];
        return _buildTemplateCard(template, controller);
      },
    );
  });
}

  /// Build List View
  Widget _buildListView(TemplateController controller) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.filteredTemplates.length,
      itemBuilder: (context, index) {
        final template = controller.filteredTemplates[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildListTileCard(template, controller),
        );
      },
    );
  }

  /// Build Template Card (Grid)
/// Build Template Card (Grid) - UPDATED WITH IMAGE SUPPORT
Widget _buildTemplateCard(TemplateModel template, TemplateController controller) {
  final isSelected = template.id == controller.selectedTemplateId.value;
  final isPremium = template.isPremium;
  
  return GlassCard(
    onTap: () => Get.to(() => TemplatePreviewScreen(template: template)),
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Template Preview with Image
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: template.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Try to load the template image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    template.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // If image fails to load, show placeholder
                      return Container(
                        color: template.primaryColor.withOpacity(0.2),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.description,
                              size: 32,
                              color: isSelected ? Colors.white : Colors.white60,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              template.name,
                              style: GoogleFonts.inter(
                                color: isSelected ? Colors.white : Colors.white60,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                
                // Selection indicator
                if (isSelected)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                
                // Premium badge
                if (isPremium)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'PREMIUM',
                        style: GoogleFonts.inter(
                          color: Colors.black87,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Template Info
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.name,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    template.category,
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (template.isPopular)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '🔥',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        // Select Button
        SizedBox(
          width: double.infinity,
          child: GlassButton(
            text: isSelected ? 'Selected' : 'Preview',
            height: 32,
            onPressed: isSelected ? null : () => Get.to(() => TemplatePreviewScreen(template: template)),
            color: isSelected ? Colors.green : AppColors.primary,
          ),
        ),
      ],
    ),
  );
}

/// Build List Tile Card - UPDATED WITH IMAGE SUPPORT
Widget _buildListTileCard(TemplateModel template, TemplateController controller) {
  final isSelected = template.id == controller.selectedTemplateId.value;
  
  return GlassCard(
    onTap: () => Get.to(() => TemplatePreviewScreen(template: template)),
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        // Template thumbnail with image
        Container(
          width: 60,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              template.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: template.primaryColor.withOpacity(0.2),
                  child: Icon(
                    Icons.description,
                    color: Colors.white60,
                    size: 24,
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Template info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      template.name,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (template.isPremium)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'PRO',
                        style: GoogleFonts.inter(
                          color: Colors.amber,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              Text(
                template.category,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                template.description,
                style: GoogleFonts.inter(
                  color: Colors.white60,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Selection indicator
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isSelected ? Colors.green : Colors.white.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isSelected ? Icons.check : Icons.arrow_forward_ios,
            color: isSelected ? Colors.white : Colors.white60,
            size: 16,
          ),
        ),
      ],
    ),
  );
}
  /// Build Loading Widget
  Widget _buildLoadingWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.white),
          const SizedBox(height: 16),
          Text(
            'Loading templates...',
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Build Empty Widget
  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.white.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No templates found',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          GlassButton(
            text: 'Clear Filters',
            onPressed: () {
              final controller = Get.find<TemplateController>();
              controller.filterByCategory('All');
              controller.searchTemplates('');
            },
          ),
        ],
      ),
    );
  }
}