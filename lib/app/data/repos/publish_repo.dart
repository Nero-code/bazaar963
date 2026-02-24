import 'package:bazaar963/app/data/dtos/publish/publish_request_dto.dart';
import 'package:bazaar963/app/data/sources/remote/publish_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/publish/publish_contract.dart';
import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/services/client_helper.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';

class PublishRepo implements PublishContract {
  const PublishRepo({
    required PublishRemoteSource remoteSource,
    required NetworkInfo networkInfo,
    required Logger logger,
  }) : _remoteSource = remoteSource,
       _networkInfo = networkInfo,
       _logger = logger;
  final PublishRemoteSource _remoteSource;
  final NetworkInfo _networkInfo;
  final Logger _logger;

  @override
  Future<Either<PublishFailure, List<PublishItem>>> getPublishRequests({int page = 1}) async {
    return _handleRequest(
      () => _remoteSource.getPublishRequests(page: page),
      (res) => res.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<PublishFailure, PublishRequest>> getPublishRequestDetails(String id) {
    return _handleRequest(() => _remoteSource.getPublishRequestDetails(id), (res) => res.toEntity());
  }

  @override
  Stream<Result<PublishImage>> uploadImages(List<XFile> images) async* {
    _logger.t('publish repo: uploadImages');

    var totalProgress = 0.0;

    double getProgress(double progress, int i, int totalImages) {
      if (progress == 1) {
        totalProgress = (i + 1);
        return totalProgress / totalImages;
      }
      return (totalProgress + progress) / totalImages;
    }

    if (await _networkInfo.hasInternetAccess) {
      if (images.isEmpty) {
        _logger.t('publish repo: images is empty');
        yield const Result<PublishImage>(data: null, error: 'empty list', progress: -1);
        return;
      }
      final totalImages = images.length;
      for (int i = 0; i < totalImages; i++) {
        _logger.t('publish repo: image $i of $totalImages');
        final image = images[i];
        final stream = _remoteSource.uploadImage(image);
        // yield* stream.map((result) => result.map((date) => date?.toEntity()));
        yield* stream.map(
          (result) => Result<PublishImage>(
            data: result.data?.toEntity(),
            // progress -> [0,1]
            // totalProgress -> [0,1]
            progress: getProgress(result.progress, i, totalImages),
            error: result.error,
          ),
        );
      }
    }
    return;
  }

  @override
  Future<Either<PublishFailure, Unit>> addRequest({required PublishRequest ad}) {
    return _handleRequest(() => _remoteSource.addRequest(PublishRequestDto.fromEntity(ad)), (res) => unit);
  }

  @override
  Future<Either<PublishFailure, Unit>> deleteRequest({required String requestId}) {
    return _handleRequest(() => _remoteSource.deleteRequest(requestId), (res) => unit);
  }

  @override
  Future<Either<PublishFailure, Extra>> getExtras() async {
    _logger.t('AdsRepo getExtras');
    if (await _networkInfo.hasInternetAccess) {
      try {
        final res = await _remoteSource.getExtras();

        return Right(
          Extra(
            cities: res.cities.map((e) => e.toEntity()).toList(),
            models: res.models.map((e) => e.toEntity()).toList(),
            manufacturers: res.manufacturers.map((e) => e.toEntity()).toList(),
          ),
        );
      } catch (e) {
        _logger.e('Error from `AdsRepo` -> `getExtras`', error: e);
        return const Left(PublishFailure.unexpectedError());
      }
    }

    return const Left(PublishFailure.noInternetConnection());
  }

  /// A reusable wrapper for handling API requests and their specific errors.
  Future<Either<PublishFailure, R>> _handleRequest<T, R>(
    Future<T> Function() request,
    R Function(T res) onSuccess,
  ) async {
    if (await _networkInfo.hasInternetAccess) {
      _logger.d('Ads Repo has connection!');
      try {
        final res = await request();
        return Right(onSuccess(res));
      } on DioException catch (e, s) {
        _logger.e('DioException in _handleRequest ${e.response?.realUri}', error: e, stackTrace: s);
        switch (e.type) {
          case DioExceptionType.connectionError:
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return const Left(PublishFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null) {
              if (e.response!.statusCode! >= 500) {
                return const Left(PublishFailure.serverError());
              }
              if (e.response!.statusCode == 401) {
                return const Left(PublishFailure.noInternetConnection());
              }
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return const Left(PublishFailure.unexpectedError()); // Default for unhandled Dio errors
      } catch (e, s) {
        _logger.e('Error $e', error: e, stackTrace: s);
        return const Left(PublishFailure.unexpectedError());
      }
    }
    return const Left(PublishFailure.noInternetConnection());
  }

  @override
  Future<Either<PublishFailure, Unit>> boostAd(String id) {
    return _handleRequest(() => _remoteSource.boostAd(id), (res) => unit);
  }
}
