import 'dart:async';

import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ads_bloc.freezed.dart';
part 'ads_event.dart';
part 'ads_state.dart';

class AdsBloc extends Bloc<AdsEvent, AdsState> {
  final AdsUsecases _usecases;
  Timer? _likeDebounceTimer;

  AdsBloc(this._usecases) : super(const AdsState()) {
    on<_LoadFirstPage>((event, emit) async {
      emit(state.copyWith(status: AdsStatus.loading));
      final either = await _usecases.getAds(page: 1);
      either.fold(
        (failure) => emit(state.copyWith(status: AdsStatus.failure, failure: failure)),
        (success) => emit(
          state.copyWith(
            status: AdsStatus.success,
            ads: success,
            favIds: success.where((element) => element.isFav).map((e) => e.id.toString()).toSet(),
            currentPage: 1,
          ),
        ),
      );
    });
    on<_LoadMorePages>((event, emit) async {
      emit(state.copyWith(status: AdsStatus.loading));
      final either = await _usecases.getAds(page: event.page + 1, filter: event.filter);
      either.fold((failure) => emit(state.copyWith(status: AdsStatus.failure, failure: failure)), (success) {
        final newFavs = success.where((element) => element.isFav).map((e) => e.id.toString());
        final updatedFavs = <String>{...(state.favIds), ...newFavs};
        emit(
          state.copyWith(
            status: AdsStatus.success,
            ads: state.ads + success,
            favIds: updatedFavs,
            currentPage: event.page + 1,
          ),
        );
      });
    });

    on<_Like>((event, emit) {
      // 1. CAPTURE the original favorite IDs from the current state. This is our 'undo' information.
      final originalFavIds = state.favIds;

      // 2. Determine the new state by toggling the presence of the adId.
      final newFavIds = Set<String>.from(originalFavIds);
      final isCurrentlyLiked = newFavIds.contains(event.adId);

      if (isCurrentlyLiked) {
        newFavIds.remove(event.adId);
      } else {
        newFavIds.add(event.adId);
      }

      // 3. Emit the new optimistic state INSTANTLY for a responsive UI.
      emit(state.copyWith(favIds: newFavIds));

      // 4. Debounce the network call (the side-effect).
      _likeDebounceTimer?.cancel();
      _likeDebounceTimer = Timer(const Duration(milliseconds: 500), () async {
        // The final state to be sent to the backend is the opposite of the original state.
        final newLikeStatus = !isCurrentlyLiked;
        final either = await _usecases.like(adId: event.adId, liked: newLikeStatus);

        // 5. After the network call, handle the failure case.
        either.fold(
          (failure) {
            // The API call failed! Revert the UI back to its original state.
            // We must read the state again in case other events have changed it,
            // but we revert using the 'originalFavIds' we captured at the beginning.
            emit(state.copyWith(favIds: originalFavIds));
          },
          (success) {
            // The API call succeeded. The optimistic UI was correct. Do nothing.
          },
        );
      });
    });
  }

  @override
  Future<void> close() {
    _likeDebounceTimer?.cancel();
    return super.close();
  }
}
