import 'package:get/get.dart';
import 'package:wedding/core/router/app_routes.dart';
import 'package:wedding/core/widgets/main_binding.dart';
import 'package:wedding/core/widgets/main_shell.dart';
import 'package:wedding/features/splash/presentation/pages/splash_page.dart';

class AppPages {
  AppPages._();

  static final pages = <GetPage>[
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainShell(),
      binding: MainBinding(),
    ),
  ];
}
