part of 'profile_cubit.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    Profile? profile,
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    ProfileFailure? failure,
  }) = _ProfileState;
}
