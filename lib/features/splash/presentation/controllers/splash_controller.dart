import 'package:get/get.dart';
import 'package:wedding/core/router/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _start();
  }

  Future<void> _start() async {
    // Put startup work here (check login, load data...)
    await Future<void>.delayed(const Duration(seconds: 1));
    Get.offAllNamed(AppRoutes.main);
  }
}
