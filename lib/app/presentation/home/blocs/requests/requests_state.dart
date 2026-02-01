part of 'requests_cubit.dart';

@freezed
abstract class RequestsState with _$RequestsState {
  const factory RequestsState({
    required List<PublishRequest> requests,
    @Default(false) bool isLoading,
    @Default(false) hasError,
    AdsFailure? failure,
  }) = _RequestsState;
}
