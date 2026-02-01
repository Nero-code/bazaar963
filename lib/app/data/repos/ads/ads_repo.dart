import 'package:bazaar963/app/data/dtos/publish_request_dto.dart';
import 'package:bazaar963/app/data/sources/remote/ads_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/entities/ads/extra.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class AdsRepo implements AdsContract {
  const AdsRepo({required AdsRemoteSource remoteSource, required NetworkInfo networkInfo, required Logger logger})
    : _remoteSource = remoteSource,
      _networkInfo = networkInfo,
      _logger = logger;
  final AdsRemoteSource _remoteSource;
  final NetworkInfo _networkInfo;
  final Logger _logger;

  @override
  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter}) async {
    return _handleRequest(
      () => _remoteSource.getAds(page: page, filter: filter),
      (res) => res.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked}) async {
    return _handleRequest(() => _remoteSource.like(adId, liked), (_) => unit);
  }

  @override
  Future<Either<AdsFailure, List<PublishRequest>>> getPublishRequests() async {
    return _handleRequest(() => _remoteSource.getPublishRequests(), (res) => res.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<AdsFailure, Unit>> addRequest({required PublishRequest request}) {
    return _handleRequest(() => _remoteSource.addRequest(PublishRequestDto.fromEntity(request)), (res) => unit);
  }

  @override
  Future<Either<AdsFailure, Extra>> getExtras() async {
    if (await _networkInfo.hasInternetAccess) {
      try {
        final res = await _remoteSource.getExtras();

        return Right(
          Extra(
            cities: res.cities.map((e) => e.toEntity()).toList(),
            models: res.models.map((e) => e.toEntity()).toList(),
          ),
        );
      } catch (e) {
        _logger.e('Error from `AdsRepo` -> `getExtras`', error: e);
        return Left(AdsFailure.unexpectedError());
      }
    }

    return Left(AdsFailure.noInternetConnection());
  }

  /// A reusable wrapper for handling API requests and their specific errors.
  Future<Either<AdsFailure, R>> _handleRequest<T, R>(Future<T> Function() request, R Function(T res) onSuccess) async {
    if (await _networkInfo.hasInternetAccess) {
      try {
        final res = await request();
        return Right(onSuccess(res));
      } on DioException catch (e) {
        _logger.e('DioException in _handleRequest', error: e);
        switch (e.type) {
          case DioExceptionType.connectionError:
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return Left(AdsFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null && e.response!.statusCode! >= 500) {
              return Left(AdsFailure.serverError());
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return Left(AdsFailure.unexpectedError()); // Default for unhandled Dio errors
      } catch (e) {
        _logger.e('Error from `AdsRepo` -> `getAds`', error: e);
        return Left(AdsFailure.unexpectedError());
      }
    }
    return Left(AdsFailure.noInternetConnection());
  }
}
