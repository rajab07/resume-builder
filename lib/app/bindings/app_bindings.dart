import 'package:get/get.dart';

import '../controllers/cover_leter_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/resume_controller.dart';
import '../controllers/settngs_controller.dart';
import '../controllers/splash_controller.dart';
import '../controllers/template_controller.dart';

import '../services/ai_service.dart';
import '../services/pdf_service.dart';
import '../services/storage_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {

    //-----------------------------
    // SERVICES
    //-----------------------------
    Get.put(StorageService(), permanent: true);
    Get.put(PdfService(), permanent: true);
    Get.put(AIService(), permanent: true);

    //-----------------------------
    // CONTROLLERS
    //-----------------------------
    Get.put(ProfileController(), permanent: true);
    Get.put(TemplateController(), permanent: true);
    Get.put(ResumeController(), permanent: true);

    Get.lazyPut(() => SplashController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => CoverLetterController());

    Get.put(SettingsController(), permanent: true);
  }
}