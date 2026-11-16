import 'package:get/get.dart';
import 'package:wedding/core/widgets/nav_controller.dart';
import 'package:wedding/features/home/presentation/bindings/home_binding.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavController>(() => NavController());
    HomeBinding().dependencies();
  }
}
