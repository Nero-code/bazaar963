import 'package:bazaar963/app/data/dtos/vehicles/vehicle_ad_dto.dart';
import 'package:bazaar963/app/domain/entities/vehicles/filter.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';

abstract class AdsRemoteSource {
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter});
  Future<void> like(String adId, bool liked);
  Future<void> share(String adId);
}

class AdsRemoteSourceImpl implements AdsRemoteSource {
  const AdsRemoteSourceImpl(this._client);
  final DioClientHelper _client;

  @override
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter}) async {
    return await _client.getListHandler(
      ApiRoutes.ads,
      VehicleAdDto.fromJson,
      queryParams: {'page': '$page', if (filter != null) ...filter.toJson()},
    );
  }

  @override
  Future<void> like(String adId, bool liked) async {
    await _client.postHandler(ApiRoutes.like, {'liked': liked});
  }

  @override
  Future<void> share(String adId) async {
    // TODO: implement share
    throw UnimplementedError();
  }
}
