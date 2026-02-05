part of 'favorites_cubit.dart';

enum FavoritesStatus { initial, loading, success, failure }

@freezed
abstract class FavoritesState with _$FavoritesState {
  const factory FavoritesState({
    @Default(FavoritesStatus.initial) FavoritesStatus status,
    @Default([]) List<VehicleAd> ads,
    @Default({}) Set<String> favIds,
    @Default(1) int currentPage,
    AdsFailure? failure,
  }) = _FavoritesState;
}
