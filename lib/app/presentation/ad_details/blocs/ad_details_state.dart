part of 'ad_details_cubit.dart';

@freezed
abstract class AdDetailsState with _$AdDetailsState {
  const factory AdDetailsState.initial() = _Initial;
  const factory AdDetailsState.loading() = _Loading;
  const factory AdDetailsState.success({required VehicleFull ad}) = _Success;
  const factory AdDetailsState.failure({required AdsFailure fail}) = _Failure;
}
