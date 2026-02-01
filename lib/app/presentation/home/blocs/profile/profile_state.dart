part of 'profile_cubit.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    Profile? profile,
    @Default(true) bool isLoading,
    @Default(false) bool isError,
    AccountFailure? failure,
  }) = _ProfileState;
}
