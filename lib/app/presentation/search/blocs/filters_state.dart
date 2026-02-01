part of 'filters_cubit.dart';

@freezed
abstract class FiltersState with _$FiltersState {
  const factory FiltersState.initial({required Extra extra}) = _Initial;
}
