import 'package:wedding/core/network/api_client.dart';
import 'package:wedding/core/network/api_endpoints.dart';
import 'package:wedding/features/home/data/models/home_model.dart';

class HomeRemoteDataSource {
  const HomeRemoteDataSource(this._api);
  final ApiClient _api;

  Future<List<HomeModel>> getHomeItems() => _api.get(
        ApiEndpoints.homeItems,
        fromJson: (json) => (json as List)
            .map((e) => HomeModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
