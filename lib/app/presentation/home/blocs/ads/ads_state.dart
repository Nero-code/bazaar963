part of 'ads_bloc.dart';

enum AdsStatus { initial, loading, success, failure }

@freezed
abstract class AdsState with _$AdsState {
  const factory AdsState({
    @Default(AdsStatus.initial) AdsStatus status,
    @Default([]) List<VehicleAd> ads,
    @Default({}) Set<String> favIds,
    @Default(false) bool hasReachedMax,
    @Default(0) int currentPage,
    AdsFailure? failure,
  }) = _AdsState;
}
