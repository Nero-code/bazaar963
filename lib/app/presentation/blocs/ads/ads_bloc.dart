import 'dart:async';

import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ads_bloc.freezed.dart';
part 'ads_event.dart';
part 'ads_state.dart';

class AdsBloc extends Bloc<AdsEvent, AdsState> {
  final AdsUsecases _usecases;
  late final StreamSubscription<Either<Like, Like>> likesSub;

  final List<VehicleAd> _ads = [];

  AdsBloc(this._usecases) : super(const AdsState()) {
    likesSub = _usecases.likesStream.listen((event) {
      final newSet = Set<String>.from(state.favIds);
      event.fold(
        (unlike) {
          if (unlike.state && !state.favIds.contains(unlike.id)) {
            newSet.add(unlike.id);
          }
          if (!unlike.state && state.favIds.contains(unlike.id)) {
            newSet.remove(unlike.id);
          }
        },
        (like) {
          if (like.state && !state.favIds.contains(like.id)) {
            newSet.remove(like.id);
          }
          if (!like.state && state.favIds.contains(like.id)) {
            newSet.add(like.id);
          }
        },
      );
      // ignore: invalid_use_of_visible_for_testing_member
      emit(state.copyWith(favIds: newSet));
    });
    on<_LoadFirstPage>((event, emit) async {
      emit(state.copyWith(status: AdsStatus.loading));
      final either = await _usecases.getAds(page: 1, filter: event.filter, searchMode: event.searchMode);
      either.fold(
        (failure) => emit(state.copyWith(status: AdsStatus.failure, failure: failure)),
        (success) => emit(
          state.copyWith(
            status: AdsStatus.success,
            ads: success,
            favIds: success.where((e) => e.isFavorite).map((e) => e.id.toString()).toSet(),
            currentPage: 1,
          ),
        ),
      );
    });
    on<_LoadMorePages>((event, emit) async {
      emit(state.copyWith(status: AdsStatus.loading));
      final either = await _usecases.getAds(page: event.page + 1, filter: event.filter, searchMode: event.searchMode);
      either.fold(
        (failure) {
          emit(state.copyWith(status: AdsStatus.failure, failure: failure));
        },
        (success) {
          final newFavs = success.where((element) => element.isFavorite).map((e) => e.id.toString());
          final updatedFavs = <String>{...(state.favIds), ...newFavs};
          emit(
            state.copyWith(
              status: AdsStatus.success,
              ads: (state.ads + success),
              favIds: updatedFavs,
              currentPage: event.page + 1,
            ),
          );
        },
      );
    });

    on<_Like>((event, emit) {
      _usecases.add(Like(event.adId, !state.favIds.contains(event.adId)));
      final newSet = Set<String>.from(state.favIds);
      newSet.contains(event.adId) ? newSet.remove(event.adId) : newSet.add(event.adId);
      emit(state.copyWith(favIds: newSet));
    });
  }

  @override
  Future<void> close() {
    likesSub.cancel();
    return super.close();
  }
}
