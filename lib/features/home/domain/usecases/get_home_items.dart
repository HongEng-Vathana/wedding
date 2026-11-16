import 'package:wedding/features/home/domain/entities/home_item.dart';
import 'package:wedding/features/home/domain/repositories/home_repository.dart';

class GetHomeItems {
  const GetHomeItems(this._repository);
  final HomeRepository _repository;

  Future<List<HomeItem>> call() => _repository.getHomeItems();
}
