part of 'banner_cubit.dart';

@freezed
abstract class BannerState with _$BannerState {
  const factory BannerState.initial() = _Initial;
  const factory BannerState.loading() = _Loading;
  const factory BannerState.success({required List<AdBanner> banners}) = _Success;
  const factory BannerState.failure({required AdsFailure failure}) = _Failure;
}
