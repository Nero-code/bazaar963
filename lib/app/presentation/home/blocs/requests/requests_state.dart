part of 'requests_cubit.dart';

@freezed
abstract class RequestsState with _$RequestsState {
  const factory RequestsState({
    required List<PublishItem> requests,
    @Default(1) int page,
    @Default(false) bool isLoading,
    @Default(false) hasError,
    PublishFailure? failure,
  }) = _RequestsState;
}
