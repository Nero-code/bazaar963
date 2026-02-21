import 'dart:async';

import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorites_cubit.freezed.dart';
part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final AdsUsecases _usecases;
  late final StreamSubscription<Either<Like, Like>> likesSub;

  FavoritesCubit(this._usecases) : super(const FavoritesState()) {
    likesSub = _usecases.likesStream.listen((event) {
      final newSet = Set<String>.from({...state.favIds});
      event.fold(
        (unlike) {
          if (unlike.state && !state.favIds.contains(unlike.id)) {
            print('unlike: ${unlike.id}: ${unlike.state}');
            newSet.add(unlike.id);
          }
          if (!unlike.state && state.favIds.contains(unlike.id)) {
            print('unlike: ${unlike.id}: ${unlike.state}');
            newSet.remove(unlike.id);
          }
        },
        (like) {
          if (like.state && !state.favIds.contains(like.id)) {
            print('like: ${like.id}: ${like.state}');
            newSet.remove(like.id);
          }
          if (!like.state && state.favIds.contains(like.id)) {
            print('like: ${like.id}: ${like.state}');
            newSet.add(like.id);
          }
        },
      );
      emit(state.copyWith(favIds: Set.from({...newSet})));
    });
  }

  void loadFirstPage() async {
    emit(state.copyWith(status: FavoritesStatus.loading));
    final either = await _usecases.getFavoritesAds(page: 1);
    either.fold(
      (l) => emit(state.copyWith(status: FavoritesStatus.failure, failure: l)),
      (r) => emit(
        state.copyWith(
          status: FavoritesStatus.success,
          ads: r,
          favIds: r.where((element) => element.isFavorite).map((e) => e.id.toString()).toSet(),
        ),
      ),
    );
  }

  void loadMorePages() async {
    emit(state.copyWith(status: FavoritesStatus.loading));
    final either = await _usecases.getFavoritesAds(page: state.currentPage + 1);
    either.fold(
      (failure) {
        emit(state.copyWith(status: FavoritesStatus.failure, failure: failure));
      },
      (success) {
        final newFavs = success.where((element) => element.isFavorite).map((e) => e.id.toString());
        final updatedFavs = <String>{...(state.favIds), ...newFavs};
        emit(
          state.copyWith(
            status: FavoritesStatus.success,
            ads: state.ads + success,
            favIds: updatedFavs,
            currentPage: state.currentPage + 1,
          ),
        );
      },
    );
  }

  void like(String adId) {
    _usecases.add(Like(adId, !state.favIds.contains(adId)));
    final newSet = Set<String>.from({...state.favIds});
    newSet.contains(adId) ? newSet.remove(adId) : newSet.add(adId);
    emit(state.copyWith(favIds: newSet));
  }
}
