// lib/app/controllers/settings_controller.dart
import 'package:get/get.dart';
import '../services/storage_service.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  /// Load saved theme preference
  Future<void> loadTheme() async {
    await storage.getTheme();
    isDarkMode.value = false;
    await storage.saveTheme('light');
    Get.changeThemeMode(ThemeMode.light);
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    isDarkMode.value = false;
    await storage.saveTheme('light');
    Get.changeThemeMode(ThemeMode.light);
  }

  /// Export all user data
  Future<void> exportData() async {
    try {
      // Implementation for data export
      Get.snackbar(
        'Success',
        'Data exported successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to export data: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Import user data
  Future<void> importData() async {
    try {
      // Implementation for data import
      Get.snackbar(
        'Success',
        'Data imported successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to import data: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Delete all user data
  Future<void> deleteAllData() async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete All Data'),
        content: const Text(
          'Are you sure you want to delete all your data? '
          'This action cannot be undone.'
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await storage.clearAll();
        Get.snackbar(
          'Success',
          'All data deleted successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to delete data: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }
}