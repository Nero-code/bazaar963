part of 'publish_cubit.dart';

final class PublishState extends Equatable {
  final PublishRequest request;
  final Extra extra;
  final bool isLoading, isError, isDone;
  final PublishFailure? failure;

  const PublishState({
    required this.request,
    this.extra = const Extra(cities: [], models: [], manufacturers: []),
    this.failure,
    this.isLoading = false,
    this.isError = false,
    this.isDone = false,
  });

  PublishState copyWith({
    Extra? extra,
    PublishRequest? request,
    PublishFailure? failure,
    bool? isLoading,
    bool? isError,
    bool? isDone,
  }) => PublishState(
    extra: extra ?? this.extra,
    request: request ?? this.request,
    isLoading: isLoading ?? this.isLoading,
    isError: isError ?? this.isError,
    failure: failure ?? this.failure,
    isDone: isDone ?? this.isDone,
  );

  @override
  // TODO: implement props
  List<Object?> get props => [request, extra.cities.length, extra.models.length, failure, isLoading, isError, isDone];
}
