part of 'bundles_cubit.dart';

@freezed
abstract class BundlesState with _$BundlesState {
  const factory BundlesState.initial() = _Initial;
  const factory BundlesState.loading() = _Loading;
  const factory BundlesState.success({required List<Bundle> bundles}) = _Success;
  const factory BundlesState.failure({required AdsFailure failure}) = _Failure;
}
