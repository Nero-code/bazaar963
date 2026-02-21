part of 'my_packages_cubit.dart';

@freezed
class MyPackagesState with _$MyPackagesState {
  const factory MyPackagesState.initial() = _Initial;
  const factory MyPackagesState.loading() = _Loading;
  const factory MyPackagesState.success({required Package pack}) = _Success;
  const factory MyPackagesState.failure({required PackageFailure failure}) = _Failure;
}
