import 'package:bazaar963/app/data/dtos/extras/city_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/extra_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/manufacturer_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/vehicle_model_dto.dart';
import 'package:bazaar963/app/data/dtos/publish/publish_image_dto.dart';
import 'package:bazaar963/app/data/dtos/publish/publish_item_dto.dart';
import 'package:bazaar963/app/data/dtos/publish/publish_request_dto.dart';
import 'package:bazaar963/app/services/client_helper.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';

abstract class PublishRemoteSource {
  Future<List<PublishItemDto>> getPublishRequests({int page = 1});
  Future<PublishRequestDto> getPublishRequestDetails(String id);
  Future<void> addRequest(PublishRequestDto publishRequestDto);
  Future<void> deleteRequest(String publishRequestId);

  Future<ExtraDto> getExtras();

  Stream<Result<PublishImageDto>> uploadImage(XFile image);
  Future<void> deleteImage(String imageId);

  Future<void> boostAd(String id);
}

class PublishRemoteSourceImpl implements PublishRemoteSource {
  final DioClientHelper _client;
  final Logger _logger;
  const PublishRemoteSourceImpl({required DioClientHelper client, required Logger logger})
    : _client = client,
      _logger = logger;

  @override
  Future<List<PublishItemDto>> getPublishRequests({int page = 1}) async {
    final response = await _client.getHandler(
      ApiRoutes.myAds,
      (j) => j,
      queryParams: {'pageNumber': '$page', 'pageSize': '20'},
    );
    final res = <PublishItemDto>[];
    for (final req in response['items']) {
      res.add(PublishItemDto.fromJson(req));
    }
    return res;
  }

  @override
  Future<PublishRequestDto> getPublishRequestDetails(String id) {
    return _client.getHandler(ApiRoutes.myAdDetails(id), PublishRequestDto.fromJson);
  }

  @override
  Stream<Result<PublishImageDto>> uploadImage(XFile image) async* {
    final fileName = image.path.split('/').last;
    final formData = FormData.fromMap({
      'Image': await MultipartFile.fromFile(
        image.path,
        filename: fileName,
        contentType: DioMediaType('image', fileName.split('.').last),
      ),
    });
    _logger.t('RemoteSource--uploadImage: \n  -$fileName \n  -${image.path}');
    yield* _client.uploadFile(url: ApiRoutes.imageUpload, formData: formData, onResult: PublishImageDto.fromJson);
  }

  @override
  Future<void> addRequest(PublishRequestDto publishRequestDto) async {
    _logger.t(publishRequestDto.toJson());
    final id = publishRequestDto.id;
    if (id == null) {
      await _client.postHandler(ApiRoutes.myAds, publishRequestDto.toJson());
    } else {
      await _client.putHandler('${ApiRoutes.myAds}/$id', publishRequestDto.toJson());
    }
  }

  @override
  Future<void> deleteRequest(String publishRequestId) {
    return _client.deleteHandler(ApiRoutes.myAdDetails(publishRequestId));
  }

  @override
  Future<void> deleteImage(String imageId) {
    // TODO: implement deleteImage
    throw UnimplementedError();
  }

  @override
  Future<ExtraDto> getExtras() async {
    final extras = await _client.getHandler(ApiRoutes.extras, (j) => j);
    final cities = (extras['cities'] as Iterable).map((e) => CityDto.fromJson(e)).toList();
    final models = (extras['models'] as Iterable).map((e) => VehicleModelDto.fromJson(e)).toList();
    final manufs = (extras['manufacturer'] as Iterable).map((e) => ManufacturerDto.fromJson(e)).toList();
    return ExtraDto(cities: cities, models: models, manufacturers: manufs);
  }

  @override
  Future<void> boostAd(String id) async {
    return await _client.postHandler(ApiRoutes.boostAd(id), {});
  }
}
