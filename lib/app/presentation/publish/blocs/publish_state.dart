part of 'publish_cubit.dart';

final class PublishState {
  final VehicleFull? ad;
  final bool isLoading, isError, isDone;
  final AdsFailure? failure;
  const PublishState({this.ad, this.failure, this.isLoading = false, this.isError = false, this.isDone = false});

  PublishState copyWith({VehicleFull? ad, AdsFailure? failure, bool? isLoading, bool? isError, bool? isDone}) =>
      PublishState(
        ad: ad ?? this.ad,
        isLoading: isLoading ?? this.isLoading,
        isError: isError ?? this.isError,
        failure: failure ?? this.failure,
        isDone: isDone ?? this.isDone,
      );
}
