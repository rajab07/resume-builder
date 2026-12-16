// lib/app/services/storage_service.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class StorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  // Storage Keys
  static const String _keyProfile = 'profile';
  static const String _keyEducation = 'education';
  static const String _keyExperience = 'experience';
  static const String _keySkills = 'skills';
  static const String _keyProjects = 'projects';
  static const String _keyCertificates = 'certificates';
  static const String _keyLanguages = 'languages';
  static const String _keySelectedTemplate = 'selected_template';
  static const String _keyTheme = 'theme';

  /// Save any data as JSON string
  Future<void> saveData(String key, dynamic data) async {
    try {
      final jsonString = jsonEncode(data);
      await _storage.write(key: key, value: jsonString);
    } catch (e) {
      print('Error saving data: $e');
    }
  }

  /// Read and decode data from storage
  Future<dynamic> readData(String key) async {
    try {
      final jsonString = await _storage.read(key: key);
      if (jsonString == null) return null;
      return jsonDecode(jsonString);
    } catch (e) {
      print('Error reading data: $e');
      return null;
    }
  }

  /// Delete specific data
  Future<void> deleteData(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      print('Error deleting data: $e');
    }
  }

  /// Clear all stored data
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      // Also clear saved images
      final appDir = await getApplicationDocumentsDirectory();
      final files = appDir.listSync();
      for (var file in files) {
        if (file is File && file.path.contains('profile_')) {
          await file.delete();
        }
      }
    } catch (e) {
      print('Error clearing data: $e');
    }
  }

  // Profile Methods
  Future<void> saveProfile(Map<String, dynamic> profile) async {
    await saveData(_keyProfile, profile);
  }

  Future<Map<String, dynamic>?> getProfile() async {
    final data = await readData(_keyProfile);
    return data as Map<String, dynamic>?;
  }

  // Education Methods
  Future<void> saveEducation(List<dynamic> education) async {
    await saveData(_keyEducation, education);
  }

  Future<List<dynamic>> getEducation() async {
    final data = await readData(_keyEducation);
    return data as List<dynamic>? ?? [];
  }

  // Experience Methods
  Future<void> saveExperience(List<dynamic> experience) async {
    await saveData(_keyExperience, experience);
  }

  Future<List<dynamic>> getExperience() async {
    final data = await readData(_keyExperience);
    return data as List<dynamic>? ?? [];
  }

  // Skills Methods
  Future<void> saveSkills(List<dynamic> skills) async {
    await saveData(_keySkills, skills);
  }

  Future<List<dynamic>> getSkills() async {
    final data = await readData(_keySkills);
    return data as List<dynamic>? ?? [];
  }

  // Projects Methods
  Future<void> saveProjects(List<dynamic> projects) async {
    await saveData(_keyProjects, projects);
  }

  Future<List<dynamic>> getProjects() async {
    final data = await readData(_keyProjects);
    return data as List<dynamic>? ?? [];
  }

  // Certificates Methods
  Future<void> saveCertificates(List<dynamic> certificates) async {
    await saveData(_keyCertificates, certificates);
  }

  Future<List<dynamic>> getCertificates() async {
    final data = await readData(_keyCertificates);
    return data as List<dynamic>? ?? [];
  }

  // Languages Methods
  Future<void> saveLanguages(List<dynamic> languages) async {
    await saveData(_keyLanguages, languages);
  }

  Future<List<dynamic>> getLanguages() async {
    final data = await readData(_keyLanguages);
    return data as List<dynamic>? ?? [];
  }

  // Template Methods
  Future<void> saveSelectedTemplate(String templateId) async {
    await _storage.write(key: _keySelectedTemplate, value: templateId);
  }

  Future<String?> getSelectedTemplate() async {
    return await _storage.read(key: _keySelectedTemplate);
  }

  // Theme Methods
  Future<void> saveTheme(String theme) async {
    await _storage.write(key: _keyTheme, value: theme);
  }

  Future<String?> getTheme() async {
    return await _storage.read(key: _keyTheme);
  }
}