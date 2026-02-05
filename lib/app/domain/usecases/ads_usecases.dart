import 'dart:async';

import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/entities/ads/extra.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class AdsUsecases {
  AdsUsecases({required AdsContract adsContract}) : _adsContract = adsContract {
    _likesSink.stream.listen((event) {
      if (eventsLikesList.where((e) => e.id == event.id && e.state != event.state).isNotEmpty) {
        eventsLikesList.remove(event);
      } else {
        eventsLikesList.add(event);
      }
      _likeDebounceTimer?.cancel();
      _likeDebounceTimer = Timer(const Duration(milliseconds: 500), () async {
        final events = Set.unmodifiable(eventsLikesList);
        eventsLikesList.clear();
        for (final event in events) {
          task(event);
        }
      });
    });
  }
  Timer? _likeDebounceTimer;
  final Set<Like> eventsLikesList = {};
  final AdsContract _adsContract;

  final _likesSink = StreamController<Like>();
  void add(Like event) => _likesSink.add(event);

  final _likesStream = StreamController<Either<Like, Like>>();
  Stream<Either<Like, Like>> get likesStream => _likesStream.stream;

  Future<Either<AdsFailure, List<VehicleAd>>> getAds({required int page, Filter? filter, bool searchMode = false}) =>
      _adsContract.getAds(page: page, filter: filter, searchMode: searchMode);
  Future<Either<AdsFailure, List<VehicleAd>>> getFavoritesAds({required int page}) =>
      _adsContract.getFavoriteAds(page: page);
  Future<Either<AdsFailure, VehicleFull>> getAdDetails({required String id}) => _adsContract.getAdDetails(id: id);
  Future<Either<AdsFailure, Unit>> like({required String adId, required bool liked}) =>
      _adsContract.like(adId: adId, liked: liked);
  Future<Either<AdsFailure, Extra>> getExtras() => _adsContract.getExtras();

  Future<Either<AdsFailure, List<PublishRequest>>> getRequests({required int page}) =>
      _adsContract.getPublishRequests(page: page);
  Future<Either<AdsFailure, VehicleFull>> getRequestDetails(String id) => _adsContract.getPublishRequestDetails(id);
  Future<Either<AdsFailure, Unit>> addRequest(VehicleFull ad) => _adsContract.addRequest(ad: ad);
  Future<Either<AdsFailure, Unit>> deleteRequest(String requestId) => _adsContract.deleteRequest(requestId: requestId);

  Future<void> task(Like event) async {
    final res = await like(adId: event.id, liked: event.state);
    final either = res.bimap((l) => event.copyWith(state: !event.state), (r) => event);
    _likesStream.add(either);
  }
}

class Like extends Equatable {
  final String id;
  final bool state;
  const Like(this.id, this.state);

  Like copyWith({String? id, bool? state}) => Like(id ?? this.id, state ?? this.state);

  @override
  List<Object?> get props => [id, state];
}
