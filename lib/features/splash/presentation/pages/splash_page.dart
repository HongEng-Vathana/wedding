import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedding/core/widgets/app_logo.dart';
import 'package:wedding/features/splash/presentation/controllers/splash_controller.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return const Scaffold(body: Center(child: AppLogo(width: 140)));
  }
}
