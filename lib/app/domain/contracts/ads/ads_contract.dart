import 'package:bazaar963/app/domain/entities/ads/extra.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AdsContract {
  //  AdsContract
  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter});
  Future<Either<AdsFailure, VehicleAd>> getAdDetails({required String id});
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked});
  Future<Either<AdsFailure, Extra>> getExtras();

  //  PublishContract
  Future<Either<AdsFailure, List<PublishRequest>>> getPublishRequests();
  Future<Either<AdsFailure, VehicleAd>> getPublishRequestDetails(String id);
  Future<Either<AdsFailure, Unit>> addRequest({required VehicleAd ad});
  Future<Either<AdsFailure, Unit>> deleteRequest({required String requestId});
}
