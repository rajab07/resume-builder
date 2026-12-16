// lib/main.dart
import 'package:ai_resume_builder/app/bindings/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/utils/app_colors.dart';
import 'app/utils/app_theme.dart';
import 'app/bindings/app_bindings.dart';


void main() {
 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return GetMaterialApp(
  title: AppStrings.appName,
  debugShowCheckedModeBanner: false,
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.light,
  defaultTransition: Transition.fadeIn,

  initialBinding: AppBindings(),


  initialRoute: AppRoutes.splash,
  getPages: AppRoutes.routes,
);
  }
}