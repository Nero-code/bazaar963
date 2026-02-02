import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/entities/ads/extra.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';

class AdsUsecases {
  const AdsUsecases({required AdsContract adsContract}) : _adsContract = adsContract;
  final AdsContract _adsContract;

  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter}) =>
      _adsContract.getAds(page: page, filter: filter);
  Future<Either<AdsFailure, VehicleAd>> getAdDetails({required String id}) => _adsContract.getAdDetails(id: id);
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked}) =>
      _adsContract.like(adId: adId, liked: liked);
  Future<Either<AdsFailure, Extra>> getExtras() => _adsContract.getExtras();

  Future<Either<AdsFailure, List<PublishRequest>>> getRequests() => _adsContract.getPublishRequests();
  Future<Either<AdsFailure, VehicleAd>> getRequestDetails(String id) => _adsContract.getPublishRequestDetails(id);
  Future<Either<AdsFailure, Unit>> addRequest(VehicleAd ad) => _adsContract.addRequest(ad: ad);
  Future<Either<AdsFailure, Unit>> deleteRequest(String requestId) => _adsContract.deleteRequest(requestId: requestId);
}
