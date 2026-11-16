import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedding/core/bindings/initial_binding.dart';
import 'package:wedding/core/router/app_pages.dart';
import 'package:wedding/core/router/app_routes.dart';
import 'package:wedding/core/theme/app_theme.dart';
import 'package:wedding/core/theme/theme_controller.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Wedding',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: Get.find<ThemeController>().mode.value,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
