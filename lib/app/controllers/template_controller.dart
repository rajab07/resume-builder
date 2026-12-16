// lib/app/controllers/template_controller.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/template_model.dart';
import '../services/storage_service.dart';

class TemplateController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  
  final templates = <TemplateModel>[].obs;
  final filteredTemplates = <TemplateModel>[].obs;
  final selectedTemplateId = ''.obs;
  final selectedCategory = 'All'.obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;
  final isGridView = true.obs;

  final categories = <String>[
    'All',
    'Professional',
    'Modern',
    'Creative',
    'Classic',
    'ATS Friendly',
    'Premium',
    'Popular',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    loadTemplates();
    loadSelectedTemplate();
  }

  void loadTemplates() {
    isLoading.value = true;
    
    final allTemplates = <TemplateModel>[
      // ============ PROFESSIONAL TEMPLATES ============
      TemplateModel(
        id: 'template_1',
        name: 'Executive Pro',
        category: 'Professional',
        imagePath: 'assets/templates/executive_pro.png',
        isPremium: true,
        isPopular: true,
        description: 'Premium executive template with elegant design',
        primaryColor: const Color(0xFF1A237E),  // color1
        secondaryColor: const Color(0xFF4FC3F7), // color2
        accentColor: const Color(0xFF4FC3F7),   // using color2 as accent
      ),
      TemplateModel(
        id: 'template_2',
        name: 'Corporate Elite',
        category: 'Professional',
        imagePath: 'assets/templates/corporate_elite.png',
        isPremium: true,
        isPopular: false,
        description: 'Clean corporate design for senior roles',
        primaryColor: const Color(0xFF0D47A1),
        secondaryColor: const Color(0xFFB3E5FC),
        accentColor: const Color(0xFFB3E5FC),
      ),
      TemplateModel(
        id: 'template_3',
        name: 'Business Classic',
        category: 'Professional',
        imagePath: 'assets/templates/business_classic.png',
        isPremium: false,
        isPopular: true,
        description: 'Timeless business resume template',
        primaryColor: const Color(0xFF263238),
        secondaryColor: const Color(0xFF78909C),
        accentColor: const Color(0xFF78909C),
      ),
      TemplateModel(
        id: 'template_4',
        name: 'Minimal Professional',
        category: 'Professional',
        imagePath: 'assets/templates/minimal_pro.png',
        isPremium: false,
        isPopular: true,
        description: 'Clean and modern professional design',
        primaryColor: const Color(0xFF455A64),
        secondaryColor: const Color(0xFFCFD8DC),
        accentColor: const Color(0xFFCFD8DC),
      ),
      TemplateModel(
        id: 'template_5',
        name: 'Elegant Executive',
        category: 'Professional',
        imagePath: 'assets/templates/elegant_executive.png',
        isPremium: true,
        isPopular: false,
        description: 'Elegant design for executive positions',
        primaryColor: const Color(0xFF4A148C),
        secondaryColor: const Color(0xFFE1BEE7),
        accentColor: const Color(0xFFE1BEE7),
      ),

      // ============ MODERN TEMPLATES ============
      TemplateModel(
        id: 'template_6',
        name: 'Glass UI',
        category: 'Modern',
        imagePath: 'assets/templates/glass_ui.png',
        isPremium: true,
        isPopular: true,
        description: 'Frosted glass modern design',
        primaryColor: const Color(0xFF6C63FF),
        secondaryColor: const Color(0xFF00D2FF),
        accentColor: const Color(0xFF00D2FF),
      ),
      TemplateModel(
        id: 'template_7',
        name: 'Gradient Pro',
        category: 'Modern',
        imagePath: 'assets/templates/gradient_pro.png',
        isPremium: true,
        isPopular: false,
        description: 'Vibrant gradient modern template',
        primaryColor: const Color(0xFFFF6B6B),
        secondaryColor: const Color(0xFFFFD93D),
        accentColor: const Color(0xFFFFD93D),
      ),
      TemplateModel(
        id: 'template_8',
        name: 'Dark Mode',
        category: 'Modern',
        imagePath: 'assets/templates/dark_mode.png',
        isPremium: false,
        isPopular: true,
        description: 'Sleek dark theme template',
        primaryColor: const Color(0xFF1A1A2E),
        secondaryColor: const Color(0xFF4A4A6A),
        accentColor: const Color(0xFF4A4A6A),
      ),
      TemplateModel(
        id: 'template_9',
        name: 'Material 3',
        category: 'Modern',
        imagePath: 'assets/templates/material_3.png',
        isPremium: false,
        isPopular: false,
        description: 'Google Material Design inspired',
        primaryColor: const Color(0xFF6200EA),
        secondaryColor: const Color(0xFF03DAC6),
        accentColor: const Color(0xFF03DAC6),
      ),
      TemplateModel(
        id: 'template_10',
        name: 'Luxury Gold',
        category: 'Modern',
        imagePath: 'assets/templates/luxury_gold.png',
        isPremium: true,
        isPopular: true,
        description: 'Premium gold accented design',
        primaryColor: const Color(0xFFD4AF37),
        secondaryColor: const Color(0xFF1C1C1C),
        accentColor: const Color(0xFF1C1C1C),
      ),

      // ============ CREATIVE TEMPLATES ============
      TemplateModel(
        id: 'template_11',
        name: 'Creative Studio',
        category: 'Creative',
        imagePath: 'assets/templates/creative_studio.png',
        isPremium: true,
        isPopular: true,
        description: 'Bold creative design for artists',
        primaryColor: const Color(0xFFFF6B6B),
        secondaryColor: const Color(0xFF4ECDC4),
        accentColor: const Color(0xFF4ECDC4),
      ),
      TemplateModel(
        id: 'template_12',
        name: 'Designer Pro',
        category: 'Creative',
        imagePath: 'assets/templates/designer_pro.png',
        isPremium: true,
        isPopular: false,
        description: 'Modern designer portfolio style',
        primaryColor: const Color(0xFF6C5CE7),
        secondaryColor: const Color(0xFFFDCB6E),
        accentColor: const Color(0xFFFDCB6E),
      ),
      TemplateModel(
        id: 'template_13',
        name: 'Neon Pulse',
        category: 'Creative',
        imagePath: 'assets/templates/neon_pulse.png',
        isPremium: false,
        isPopular: true,
        description: 'Eye-catching neon design',
        primaryColor: const Color(0xFF00FF41),
        secondaryColor: const Color(0xFFFF00FF),
        accentColor: const Color(0xFFFF00FF),
      ),
      TemplateModel(
        id: 'template_14',
        name: 'Ocean Theme',
        category: 'Creative',
        imagePath: 'assets/templates/ocean_theme.png',
        isPremium: false,
        isPopular: false,
        description: 'Calming ocean-inspired design',
        primaryColor: const Color(0xFF0077B6),
        secondaryColor: const Color(0xFF90E0EF),
        accentColor: const Color(0xFF90E0EF),
      ),
      TemplateModel(
        id: 'template_15',
        name: 'Creative Pink',
        category: 'Creative',
        imagePath: 'assets/templates/creative_pink.png',
        isPremium: true,
        isPopular: false,
        description: 'Feminine creative design',
        primaryColor: const Color(0xFFFF1493),
        secondaryColor: const Color(0xFFFF69B4),
        accentColor: const Color(0xFFFF69B4),
      ),

      // ============ CLASSIC TEMPLATES ============
      TemplateModel(
        id: 'template_16',
        name: 'Harvard Classic',
        category: 'Classic',
        imagePath: 'assets/templates/harvard_classic.png',
        isPremium: false,
        isPopular: true,
        description: 'Harvard-style classic resume',
        primaryColor: const Color(0xFFA41034),
        secondaryColor: const Color(0xFFD4A843),
        accentColor: const Color(0xFFD4A843),
      ),
      TemplateModel(
        id: 'template_17',
        name: 'Elegant Gray',
        category: 'Classic',
        imagePath: 'assets/templates/elegant_gray.png',
        isPremium: false,
        isPopular: false,
        description: 'Sophisticated gray design',
        primaryColor: const Color(0xFF9E9E9E),
        secondaryColor: const Color(0xFFF5F5F5),
        accentColor: const Color(0xFFF5F5F5),
      ),
      TemplateModel(
        id: 'template_18',
        name: 'Minimal White',
        category: 'Classic',
        imagePath: 'assets/templates/minimal_white.png',
        isPremium: false,
        isPopular: true,
        description: 'Clean minimal white design',
        primaryColor: const Color(0xFFF5F5F5),
        secondaryColor: const Color(0xFF333333),
        accentColor: const Color(0xFF333333),
      ),
      TemplateModel(
        id: 'template_19',
        name: 'Black & White',
        category: 'Classic',
        imagePath: 'assets/templates/black_white.png',
        isPremium: false,
        isPopular: true,
        description: 'Timeless black and white',
        primaryColor: const Color(0xFF000000),
        secondaryColor: const Color(0xFFFFFFFF),
        accentColor: const Color(0xFFFFFFFF),
      ),
      TemplateModel(
        id: 'template_20',
        name: 'Simple Classic',
        category: 'Classic',
        imagePath: 'assets/templates/simple_classic.png',
        isPremium: false,
        isPopular: false,
        description: 'Simple and effective classic design',
        primaryColor: const Color(0xFF546E7A),
        secondaryColor: const Color(0xFFECEFF1),
        accentColor: const Color(0xFFECEFF1),
      ),

      // ============ ATS FRIENDLY TEMPLATES ============
      TemplateModel(
        id: 'template_21',
        name: 'ATS Optimized',
        category: 'ATS Friendly',
        imagePath: 'assets/templates/ats_optimized.png',
        isPremium: false,
        isPopular: true,
        description: 'Optimized for ATS systems',
        primaryColor: const Color(0xFF1976D2),
        secondaryColor: const Color(0xFFBBDEFB),
        accentColor: const Color(0xFFBBDEFB),
      ),
      TemplateModel(
        id: 'template_22',
        name: 'Developer ATS',
        category: 'ATS Friendly',
        imagePath: 'assets/templates/developer_ats.png',
        isPremium: false,
        isPopular: true,
        description: 'ATS-friendly for developers',
        primaryColor: const Color(0xFF263238),
        secondaryColor: const Color(0xFF00E676),
        accentColor: const Color(0xFF00E676),
      ),
      TemplateModel(
        id: 'template_23',
        name: 'Data Scientist',
        category: 'ATS Friendly',
        imagePath: 'assets/templates/data_scientist.png',
        isPremium: true,
        isPopular: false,
        description: 'Perfect for data roles',
        primaryColor: const Color(0xFF0D47A1),
        secondaryColor: const Color(0xFF4CAF50),
        accentColor: const Color(0xFF4CAF50),
      ),
      TemplateModel(
        id: 'template_24',
        name: 'UI Designer ATS',
        category: 'ATS Friendly',
        imagePath: 'assets/templates/ui_designer_ats.png',
        isPremium: false,
        isPopular: false,
        description: 'ATS-friendly design portfolio',
        primaryColor: const Color(0xFF6C63FF),
        secondaryColor: const Color(0xFFFF6584),
        accentColor: const Color(0xFFFF6584),
      ),
      TemplateModel(
        id: 'template_25',
        name: 'Student ATS',
        category: 'ATS Friendly',
        imagePath: 'assets/templates/student_ats.png',
        isPremium: false,
        isPopular: true,
        description: 'Perfect for students and interns',
        primaryColor: const Color(0xFF2196F3),
        secondaryColor: const Color(0xFFE3F2FD),
        accentColor: const Color(0xFFE3F2FD),
      ),
    ];

    templates.value = allTemplates;
    filteredTemplates.value = allTemplates;
    isLoading.value = false;
    
    print('✅ Loaded ${templates.length} templates with colors');
  }

  // ... rest of your controller methods

  Future<void> loadSelectedTemplate() async {
    final id = await storage.getSelectedTemplate();
    if (id != null && id.isNotEmpty) {
      selectedTemplateId.value = id;
      print('📌 Selected template: $id');
    }
  }

  Future<void> selectTemplate(String id) async {
    selectedTemplateId.value = id;
    await storage.saveSelectedTemplate(id);
    print('✅ Template selected: $id');
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    applyFilters();
  }

  void searchTemplates(String query) {
    searchQuery.value = query.toLowerCase();
    applyFilters();
  }

  void applyFilters() {
    List<TemplateModel> result = templates.toList();

    if (selectedCategory.value != 'All') {
      if (selectedCategory.value == 'Premium') {
        result = result.where((t) => t.isPremium).toList();
      } else if (selectedCategory.value == 'Popular') {
        result = result.where((t) => t.isPopular).toList();
      } else {
        result = result.where((t) => t.category == selectedCategory.value).toList();
      }
    }

    if (searchQuery.value.isNotEmpty) {
      result = result.where((t) => 
        t.name.toLowerCase().contains(searchQuery.value) ||
        t.category.toLowerCase().contains(searchQuery.value) ||
        t.description.toLowerCase().contains(searchQuery.value)
      ).toList();
    }

    filteredTemplates.value = result;
  }

  TemplateModel? getTemplateById(String id) {
    try {
      return templates.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  TemplateModel? getSelectedTemplate() {
    return getTemplateById(selectedTemplateId.value);
  }

  List<TemplateModel> getTemplatesByCategory(String category) {
    return templates.where((t) => t.category == category).toList();
  }

  List<TemplateModel> getPremiumTemplates() {
    return templates.where((t) => t.isPremium).toList();
  }

  List<TemplateModel> getPopularTemplates() {
    return templates.where((t) => t.isPopular).toList();
  }

  void toggleViewMode() {
    isGridView.value = !isGridView.value;
  }

  int getTemplateCount(String category) {
    if (category == 'All') return templates.length;
    if (category == 'Premium') return getPremiumTemplates().length;
    if (category == 'Popular') return getPopularTemplates().length;
    return getTemplatesByCategory(category).length;
  }
}