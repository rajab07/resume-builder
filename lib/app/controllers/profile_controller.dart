// lib/app/controllers/profile_controller.dart
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/profile_model.dart';
import '../models/education_model.dart';
import '../models/experience_model.dart';
import '../models/skill_model.dart';
import '../models/project_model.dart';
import '../models/certificate_model.dart';
import '../models/language_model.dart';
import '../services/storage_service.dart';
import 'package:flutter/material.dart';
class ProfileController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  final uuid = const Uuid();

  // Profile
  final profile = ProfileModel().obs;
  final isProfileComplete = false.obs;

  // Text Controllers for form fields
  final nameController = TextEditingController();
  final professionController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final websiteController = TextEditingController();
  final linkedinController = TextEditingController();
  final githubController = TextEditingController();
  final portfolioController = TextEditingController();
  final aboutController = TextEditingController();
  final profileImagePath = ''.obs;

  // Lists
  final educationList = <EducationModel>[].obs;
  final experienceList = <ExperienceModel>[].obs;
  final skillList = <SkillModel>[].obs;
  final projectList = <ProjectModel>[].obs;
  final certificateList = <CertificateModel>[].obs;
  final languageList = <LanguageModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAllData();
  }

  @override
  void onClose() {
    // Dispose controllers
    nameController.dispose();
    professionController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    websiteController.dispose();
    linkedinController.dispose();
    githubController.dispose();
    portfolioController.dispose();
    aboutController.dispose();
    super.onClose();
  }

  /// Load all user data from storage
  Future<void> loadAllData() async {
    await loadProfile();
    await loadEducation();
    await loadExperience();
    await loadSkills();
    await loadProjects();
    await loadCertificates();
    await loadLanguages();
    checkProfileCompletion();
  }

  // ========== PROFILE METHODS ==========
  Future<void> loadProfile() async {
    final data = await storage.getProfile();
    if (data != null) {
      profile.value = ProfileModel.fromJson(data);
      // Update controllers with loaded data
      nameController.text = profile.value.name;
      professionController.text = profile.value.profession;
      emailController.text = profile.value.email;
      phoneController.text = profile.value.phone;
      addressController.text = profile.value.address;
      websiteController.text = profile.value.website;
      linkedinController.text = profile.value.linkedin;
      githubController.text = profile.value.github;
      portfolioController.text = profile.value.portfolio;
      aboutController.text = profile.value.about;
      profileImagePath.value = profile.value.profileImage;
    }
  }

  Future<void> saveProfile() async {
    // Update profile from controllers
    profile.update((val) {
      val?.name = nameController.text;
      val?.profession = professionController.text;
      val?.email = emailController.text;
      val?.phone = phoneController.text;
      val?.address = addressController.text;
      val?.website = websiteController.text;
      val?.linkedin = linkedinController.text;
      val?.github = githubController.text;
      val?.portfolio = portfolioController.text;
      val?.about = aboutController.text;
      val?.profileImage = profileImagePath.value;
    });

    await storage.saveProfile(profile.value.toJson());
    checkProfileCompletion();
  }

  void updateProfileField(String key, dynamic value) {
    switch (key) {
      case 'name':
        profile.update((val) => val?.name = value);
        nameController.text = value;
        break;
      case 'profession':
        profile.update((val) => val?.profession = value);
        professionController.text = value;
        break;
      case 'email':
        profile.update((val) => val?.email = value);
        emailController.text = value;
        break;
      case 'phone':
        profile.update((val) => val?.phone = value);
        phoneController.text = value;
        break;
      case 'address':
        profile.update((val) => val?.address = value);
        addressController.text = value;
        break;
      case 'website':
        profile.update((val) => val?.website = value);
        websiteController.text = value;
        break;
      case 'linkedin':
        profile.update((val) => val?.linkedin = value);
        linkedinController.text = value;
        break;
      case 'github':
        profile.update((val) => val?.github = value);
        githubController.text = value;
        break;
      case 'portfolio':
        profile.update((val) => val?.portfolio = value);
        portfolioController.text = value;
        break;
      case 'about':
        profile.update((val) => val?.about = value);
        aboutController.text = value;
        break;
      case 'profileImage':
        profile.update((val) => val?.profileImage = value);
        profileImagePath.value = value;
        break;
    }
    saveProfile();
  }

  /// Handle profile image upload with proper saving
  Future<void> uploadProfileImage(String imagePath) async {
    try {
      // Copy image to app directory for persistence
      final File imageFile = File(imagePath);
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String newPath = '${appDir.path}/$fileName';
      
      // Copy file to app directory
      final File newImageFile = await imageFile.copy(newPath);
      
      // Update profile with new image path
      profileImagePath.value = newImageFile.path;
      updateProfileField('profileImage', newImageFile.path);
      
      Get.snackbar(
        'Success',
        'Profile image uploaded successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // ========== EDUCATION METHODS ==========
  Future<void> loadEducation() async {
    final data = await storage.getEducation();
    educationList.value = data.map((e) => EducationModel.fromJson(e)).toList();
  }

  Future<void> saveEducationList() async {
    final data = educationList.map((e) => e.toJson()).toList();
    await storage.saveEducation(data);
    checkProfileCompletion();
  }

  void addEducation(EducationModel education) {
    education.id = uuid.v4();
    educationList.add(education);
    saveEducationList();
  }

  void updateEducation(EducationModel education) {
    final index = educationList.indexWhere((e) => e.id == education.id);
    if (index != -1) {
      educationList[index] = education;
      saveEducationList();
    }
  }

  void deleteEducation(String id) {
    educationList.removeWhere((e) => e.id == id);
    saveEducationList();
  }

  // ========== EXPERIENCE METHODS ==========
  Future<void> loadExperience() async {
    final data = await storage.getExperience();
    experienceList.value = data.map((e) => ExperienceModel.fromJson(e)).toList();
  }

  Future<void> saveExperienceList() async {
    final data = experienceList.map((e) => e.toJson()).toList();
    await storage.saveExperience(data);
    checkProfileCompletion();
  }

  void addExperience(ExperienceModel experience) {
    experience.id = uuid.v4();
    experienceList.add(experience);
    saveExperienceList();
  }

  void updateExperience(ExperienceModel experience) {
    final index = experienceList.indexWhere((e) => e.id == experience.id);
    if (index != -1) {
      experienceList[index] = experience;
      saveExperienceList();
    }
  }

  void deleteExperience(String id) {
    experienceList.removeWhere((e) => e.id == id);
    saveExperienceList();
  }

  // ========== SKILLS METHODS ==========
  Future<void> loadSkills() async {
    final data = await storage.getSkills();
    skillList.value = data.map((e) => SkillModel.fromJson(e)).toList();
  }

  Future<void> saveSkillList() async {
    final data = skillList.map((e) => e.toJson()).toList();
    await storage.saveSkills(data);
    checkProfileCompletion();
  }

  void addSkill(SkillModel skill) {
    skill.id = uuid.v4();
    skillList.add(skill);
    saveSkillList();
  }

  void deleteSkill(String id) {
    skillList.removeWhere((e) => e.id == id);
    saveSkillList();
  }

  // ========== PROJECTS METHODS ==========
  Future<void> loadProjects() async {
    final data = await storage.getProjects();
    projectList.value = data.map((e) => ProjectModel.fromJson(e)).toList();
  }

  Future<void> saveProjectList() async {
    final data = projectList.map((e) => e.toJson()).toList();
    await storage.saveProjects(data);
  }

  void addProject(ProjectModel project) {
    project.id = uuid.v4();
    projectList.add(project);
    saveProjectList();
  }

  void deleteProject(String id) {
    projectList.removeWhere((e) => e.id == id);
    saveProjectList();
  }

  // ========== CERTIFICATES METHODS ==========
  Future<void> loadCertificates() async {
    final data = await storage.getCertificates();
    certificateList.value = data.map((e) => CertificateModel.fromJson(e)).toList();
  }

  Future<void> saveCertificateList() async {
    final data = certificateList.map((e) => e.toJson()).toList();
    await storage.saveCertificates(data);
  }

  void addCertificate(CertificateModel certificate) {
    certificate.id = uuid.v4();
    certificateList.add(certificate);
    saveCertificateList();
  }

  void deleteCertificate(String id) {
    certificateList.removeWhere((e) => e.id == id);
    saveCertificateList();
  }

  // ========== LANGUAGES METHODS ==========
  Future<void> loadLanguages() async {
    final data = await storage.getLanguages();
    languageList.value = data.map((e) => LanguageModel.fromJson(e)).toList();
  }

  Future<void> saveLanguageList() async {
    final data = languageList.map((e) => e.toJson()).toList();
    await storage.saveLanguages(data);
  }

  void addLanguage(LanguageModel language) {
    language.id = uuid.v4();
    languageList.add(language);
    saveLanguageList();
  }

  void deleteLanguage(String id) {
    languageList.removeWhere((e) => e.id == id);
    saveLanguageList();
  }

  // ========== HELPER METHODS ==========
  void checkProfileCompletion() {
    final hasName = profile.value.name.isNotEmpty;
    final hasProfession = profile.value.profession.isNotEmpty;
    final hasEmail = profile.value.email.isNotEmpty;
    final hasPhone = profile.value.phone.isNotEmpty;
    final hasEducation = educationList.isNotEmpty;
    final hasExperience = experienceList.isNotEmpty;
    final hasSkills = skillList.isNotEmpty;

    isProfileComplete.value = hasName && hasProfession && hasEmail && hasPhone &&
        hasEducation && hasExperience && hasSkills;
  }

  int getCompletionPercentage() {
    int count = 0;
    if (profile.value.name.isNotEmpty) count++;
    if (profile.value.email.isNotEmpty) count++;
    if (profile.value.phone.isNotEmpty) count++;
    if (profile.value.profession.isNotEmpty) count++;
    if (educationList.isNotEmpty) count++;
    if (experienceList.isNotEmpty) count++;
    if (skillList.isNotEmpty) count++;
    return (count / 7 * 100).round();
  }

  Map<String, dynamic> getAllData() {
    return {
      'profile': profile.value.toJson(),
      'education': educationList.map((e) => e.toJson()).toList(),
      'experience': experienceList.map((e) => e.toJson()).toList(),
      'skills': skillList.map((e) => e.toJson()).toList(),
      'projects': projectList.map((e) => e.toJson()).toList(),
      'certificates': certificateList.map((e) => e.toJson()).toList(),
      'languages': languageList.map((e) => e.toJson()).toList(),
    };
  }

  /// Get profile image as File or null
  File? getProfileImageFile() {
    if (profileImagePath.value.isNotEmpty) {
      final file = File(profileImagePath.value);
      if (file.existsSync()) {
        return file;
      }
    }
    return null;
  }

  void updateCertificate(CertificateModel updated) {}

  void updateLanguage(LanguageModel updated) {}

  void updateProject(ProjectModel updated) {}
}