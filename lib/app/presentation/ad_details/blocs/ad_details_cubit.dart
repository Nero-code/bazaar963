import 'dart:async';

import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_details_cubit.freezed.dart';
part 'ad_details_state.dart';

class AdDetailsCubit extends Cubit<AdDetailsState> {
  final AdsUsecases _usecases;
  late final StreamSubscription<Either<Like, Like>> _subscription;
  AdDetailsCubit(this._usecases) : super(const AdDetailsState.initial()) {
    _subscription = _usecases.likesStream.listen((event) {
      final oldAd = state.whenOrNull(success: (ad) => ad);
      final oldLike = oldAd?.isFav;
      var newLike = false;
      if (oldLike == null) return;
      event.fold(
        (unlike) {
          newLike = !oldLike;
        },
        (like) {
          newLike = oldLike;
        },
      );
      emit(AdDetailsState.success(ad: oldAd!.copyWith(isFav: newLike)));
    });
  }

  void getAdDetails(String id) async {
    emit(const AdDetailsState.loading());
    final either = await _usecases.getAdDetails(id: id);
    either.fold((l) => emit(AdDetailsState.failure(fail: l)), (r) => emit(AdDetailsState.success(ad: r)));
  }

  void like(bool liked) async {
    final ad = state.maybeWhen(orElse: () => null, success: (ad) => ad);
    if (ad == null) return;
    emit(AdDetailsState.success(ad: ad.copyWith(isFav: liked)));
    _usecases.add(Like(ad.id.toString(), liked));
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
