import 'package:wedding/features/home/data/datasources/home_remote_datasource.dart';
import 'package:wedding/features/home/domain/entities/home_item.dart';
import 'package:wedding/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remote);
  final HomeRemoteDataSource _remote;

  @override
  Future<List<HomeItem>> getHomeItems() async {
    final models = await _remote.getHomeItems();
    return models.map((m) => m.toEntity()).toList();
  }
}
