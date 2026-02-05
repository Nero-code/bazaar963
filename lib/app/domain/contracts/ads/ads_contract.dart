import 'package:bazaar963/app/domain/entities/ads/extra.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AdsContract {
  //  AdsContract
  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter, bool searchMode = false});
  Future<Either<AdsFailure, List<VehicleAd>>> getFavoriteAds({required int page});
  Future<Either<AdsFailure, List<VehicleAd>>> searchAds({required int page, Filter? filter});
  Future<Either<AdsFailure, VehicleFull>> getAdDetails({required String id});
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked});
  Future<Either<AdsFailure, Extra>> getExtras();

  //  PublishContract
  Future<Either<AdsFailure, List<PublishRequest>>> getPublishRequests({required int page});
  Future<Either<AdsFailure, VehicleFull>> getPublishRequestDetails(String id);
  Future<Either<AdsFailure, Unit>> addRequest({required VehicleFull ad});
  Future<Either<AdsFailure, Unit>> deleteRequest({required String requestId});
}
