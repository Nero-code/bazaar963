import 'package:bazaar963/app/domain/entities/vehicles/filter.dart';
import 'package:bazaar963/app/domain/entities/vehicles/vehicle_ad.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AdsContract {
  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter});
  // Future<Either<AdsFailure, List<VehicleAd>>> loadMoreAds({Filter? filter});
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked});
  Future<Either<AdsFailure, Unit>> share({required String adId});
}
