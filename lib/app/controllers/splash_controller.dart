// lib/app/controllers/splash_controller.dart
import 'package:get/get.dart';

/// Splash Screen Controller
class SplashController extends GetxController {
  
  @override
  void onInit() {
    super.onInit();
    _navigateToHome();
  }

  /// Navigate to home screen after delay
  void _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 5));
    Get.offAllNamed('/home');
  }
}
