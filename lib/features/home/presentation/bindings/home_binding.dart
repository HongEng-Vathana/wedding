import 'package:get/get.dart';
import 'package:wedding/core/network/api_client.dart';
import 'package:wedding/features/home/data/datasources/home_remote_datasource.dart';
import 'package:wedding/features/home/data/repositories/home_repository_impl.dart';
import 'package:wedding/features/home/domain/repositories/home_repository.dart';
import 'package:wedding/features/home/domain/usecases/get_home_items.dart';
import 'package:wedding/features/home/presentation/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut<HomeRepository>(
        () => HomeRepositoryImpl(Get.find<HomeRemoteDataSource>()));
    Get.lazyPut(() => GetHomeItems(Get.find<HomeRepository>()));
    Get.lazyPut(() => HomeController(Get.find<GetHomeItems>()));
  }
}
