import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/entities/banner.dart';
import 'package:bazaar963/app/domain/entities/bundle.dart';
import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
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

  Future<Either<AdsFailure, List<Bundle>>> getBundles();
  Future<Either<AdsFailure, List<AdBanner>>> getBanners();
}
