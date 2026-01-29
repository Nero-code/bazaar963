import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/entities/vehicles/filter.dart';
import 'package:bazaar963/app/domain/entities/vehicles/vehicle_ad.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';

class AdsUsecases {
  const AdsUsecases({required AdsContract adsContract}) : _adsContract = adsContract;
  final AdsContract _adsContract;

  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter}) =>
      _adsContract.getAds(page: page, filter: filter);

  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked}) =>
      _adsContract.like(adId: adId, liked: liked);

  Future<Either<AdsFailure, Unit>> share({required String adId}) => _adsContract.share(adId: adId);
}
