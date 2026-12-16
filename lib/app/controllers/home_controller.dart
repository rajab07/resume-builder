
// lib/app/controllers/home_controller.dart
import 'package:get/get.dart';

/// Home Screen Controller
class HomeController extends GetxController {
  final selectedIndex = 0.obs;

  /// Change tab index
  void changeTab(int index) {
    selectedIndex.value = index;
  }

  /// Navigate to Profile Screen
  void navigateToProfile() {
    Get.toNamed('/profile');
  }

  /// Navigate to Templates Screen
  void navigateToTemplates() {
    Get.toNamed('/templates');
  }

  /// Navigate to Cover Letter Screen
  void navigateToCoverLetter() {
    Get.toNamed('/cover-letter');
  }

  /// Navigate to Settings Screen
  void navigateToSettings() {
    Get.toNamed('/settings');
  }
}
