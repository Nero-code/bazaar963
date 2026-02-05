import 'package:bazaar963/app/data/dtos/publish_request_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/city_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/extra_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/manufacturer_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/vehicle_ad_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/vehicle_full_dto.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/errors/exceptions.dart';

abstract class AdsRemoteSource {
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter, bool searchMode = false});
  Future<List<VehicleAdDto>> getFavoriteAds({required int page});
  Future<List<VehicleAdDto>> searchAds({required int page, Filter? filter});
  Future<VehicleFullDto> getAdDetails({required String id});
  Future<ExtraDto> getExtras();
  Future<void> like(String adId, bool liked);

  Future<List<PublishRequestDto>> getPublishRequests({int page = 1});
  Future<VehicleFullDto> getPublishRequestDetails(String id);
  Future<void> addRequest(VehicleFullDto publishRequestDto);
  Future<void> deleteRequest(String publishRequestId);
}

class AdsRemoteSourceImpl implements AdsRemoteSource {
  const AdsRemoteSourceImpl(this._client);
  final DioClientHelper _client;

  @override
  Future<List<VehicleAdDto>> getAds({required int page, Filter? filter, bool searchMode = false}) async {
    final res = await _client.getHandler(
      searchMode ? ApiRoutes.search : ApiRoutes.ads,
      (json) => json,
      needsToken: false,
      queryParams: {'pageNumber': '$page', if (filter != null) ...filter.toJson()},
    );
    final list = (res['items'] as List).map((e) => VehicleAdDto.fromJson(e)).toList();
    if (list.isEmpty) throw NoContentException();
    return list;
  }

  @override
  Future<VehicleFullDto> getAdDetails({required String id}) {
    return _client.getHandler('${ApiRoutes.ads}/$id', VehicleFullDto.fromJson, needsToken: false);
  }

  @override
  Future<List<VehicleAdDto>> getFavoriteAds({required int page}) async {
    final res = await _client.getHandler(ApiRoutes.favorites, (j) => j);
    final list = (res['items'] as List).map((e) => VehicleAdDto.fromJson(e)).toList();
    return list;
  }

  @override
  Future<List<VehicleAdDto>> searchAds({required int page, Filter? filter}) async {
    final res = await _client.getHandler(
      ApiRoutes.search,
      (json) => json,
      queryParams: {'page': '$page', if (filter != null) ...filter.toJson()},
    );
    final list = (res['items'] as List).map((e) => VehicleAdDto.fromJson(e)).toList();
    return list;
  }

  @override
  Future<void> like(String adId, bool liked) async {
    await _client.postHandler('${ApiRoutes.like}?id=$adId', {});
  }

  @override
  Future<ExtraDto> getExtras() async {
    final extras = await _client.getHandler(ApiRoutes.extras, (j) => j);
    final cities = (extras['cities'] as Iterable).map((e) => CityDto.fromJson(e)).toList();
    final models = (extras['models'] as Iterable).map((e) => ManufacturerDto.fromJson(e)).toList();
    return ExtraDto(cities: cities, models: models);
  }

  @override
  Future<List<PublishRequestDto>> getPublishRequests({int page = 1}) async {
    final response = await _client.getHandler(ApiRoutes.myAds, (j) => j, queryParams: {'page': '$page'});
    final res = <PublishRequestDto>[];
    for (final req in response['items']) {
      res.add(PublishRequestDto.fromJson(req));
    }
    return res;
  }

  @override
  Future<VehicleFullDto> getPublishRequestDetails(String id) {
    return _client.getHandler(ApiRoutes.myAdDetails(id), VehicleFullDto.fromJson);
  }

  @override
  Future<void> addRequest(VehicleFullDto publishRequestDto) async {
    await _client.postHandler(ApiRoutes.myAds, publishRequestDto.toJson());
  }

  @override
  Future<void> deleteRequest(String publishRequestId) {
    return _client.deleteHandler(ApiRoutes.myAdDetails(publishRequestId));
  }
}
