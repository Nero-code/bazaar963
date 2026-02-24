import 'package:bazaar963/app/data/sources/remote/ads_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/entities/banner.dart';
import 'package:bazaar963/app/domain/entities/bundle.dart';
import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/errors/exceptions.dart';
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
  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter, bool searchMode = false}) {
    _logger.t('getAds');
    return _handleRequest(
      () => _remoteSource.getAds(page: page, filter: filter, searchMode: searchMode),
      (res) => res.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<AdsFailure, VehicleFull>> getAdDetails({required String id}) {
    _logger.t('getAdDetails');
    return _handleRequest(() => _remoteSource.getAdDetails(id: id), (res) => res.toEntity());
  }

  @override
  Future<Either<AdsFailure, List<VehicleAd>>> getFavoriteAds({required int page}) {
    return _handleRequest(() => _remoteSource.getFavoriteAds(page: page), (r) => r.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<AdsFailure, List<VehicleAd>>> searchAds({required int page, Filter? filter}) {
    return _handleRequest(
      () => _remoteSource.searchAds(page: page, filter: filter),
      (r) => r.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked}) async {
    return _handleRequest(() => _remoteSource.like(adId, liked), (_) => unit);
  }

  @override
  Future<Either<AdsFailure, Extra>> getExtras() async {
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
        return const Left(AdsFailure.unexpectedError());
      }
    }

    return const Left(AdsFailure.noInternetConnection());
  }

  @override
  Future<Either<AdsFailure, List<Bundle>>> getBundles() {
    return _handleRequest(() => _remoteSource.getBundles(), (res) => res.map((e) => e.toEntity()).toList());
  }

  @override
  Future<Either<AdsFailure, List<AdBanner>>> getBanners() async {
    return await _handleRequest(() => _remoteSource.getBanners(), (r) => r.map((e) => e.toEntity()).toList());
  }

  /// A reusable wrapper for handling API requests and their specific errors.
  Future<Either<AdsFailure, R>> _handleRequest<T, R>(Future<T> Function() request, R Function(T res) onSuccess) async {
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
            return const Left(AdsFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null && e.response!.statusCode! >= 500) {
              return const Left(AdsFailure.serverError());
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return const Left(AdsFailure.unexpectedError()); // Default for unhandled Dio errors
      } on NoContentException {
        return const Left(AdsFailure.noMoreContent());
      } catch (e, s) {
        _logger.e('Error $e', error: e, stackTrace: s);
        return const Left(AdsFailure.unexpectedError());
      }
    }
    return const Left(AdsFailure.noInternetConnection());
  }
}
