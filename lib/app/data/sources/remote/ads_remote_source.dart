import 'package:bazaar963/app/data/dtos/publish_request_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/city_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/extra_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/manufacturer_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/vehicle_ad_dto.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';

abstract class AdsRemoteSource {
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter});
  Future<VehicleAdDto> getAdDetails({required String id});
  Future<ExtraDto> getExtras();
  Future<void> like(String adId, bool liked);

  Future<List<PublishRequestDto>> getPublishRequests();
  Future<VehicleAdDto> getPublishRequestDetails(String id);
  Future<void> addRequest(VehicleAdDto publishRequestDto);
  Future<void> deleteRequest(String publishRequestId);
}

class AdsRemoteSourceImpl implements AdsRemoteSource {
  const AdsRemoteSourceImpl(this._client);
  final DioClientHelper _client;

  @override
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter}) async {
    final res = await _client.getHandler(
      ApiRoutes.ads,
      (json) => json,
      queryParams: {'page': '$page', if (filter != null) ...filter.toJson()},
    );
    final list = (res['items'] as List).map((e) => VehicleAdDto.fromJson(e)).toList();
    return list;
  }

  @override
  Future<VehicleAdDto> getAdDetails({required String id}) {
    return _client.getHandler('${ApiRoutes.ads}/$id', VehicleAdDto.fromJson);
  }

  @override
  Future<void> like(String adId, bool liked) async {
    await _client.postHandler('${ApiRoutes.like}/$adId', {'liked': liked});
  }

  @override
  Future<ExtraDto> getExtras() async {
    final extras = await _client.getHandler(ApiRoutes.extras, (j) => j);
    final cities = (extras['cities'] as Iterable).map((e) => CityDto.fromJson(e)).toList();
    final models = (extras['models'] as Iterable).map((e) => ManufacturerDto.fromJson(e)).toList();
    return ExtraDto(cities: cities, models: models);
  }

  @override
  Future<List<PublishRequestDto>> getPublishRequests() {
    return _client.getListHandler(ApiRoutes.myAds, PublishRequestDto.fromJson);
  }

  @override
  Future<VehicleAdDto> getPublishRequestDetails(String id) {
    return _client.getHandler(ApiRoutes.myAdDetails(id), VehicleAdDto.fromJson);
  }

  @override
  Future<void> addRequest(VehicleAdDto publishRequestDto) async {
    await _client.postHandler(ApiRoutes.myAds, publishRequestDto.toJson());
  }

  @override
  Future<void> deleteRequest(String publishRequestId) {
    return _client.deleteHandler(ApiRoutes.myAdDetails(publishRequestId));
  }
}
