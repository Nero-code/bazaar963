part of 'ads_bloc.dart';

@freezed
abstract class AdsEvent with _$AdsEvent {
  const factory AdsEvent.loadFirstPage({Filter? filter, @Default(false) bool searchMode}) = _LoadFirstPage;
  const factory AdsEvent.loadMorePages({required int page, Filter? filter, @Default(false) bool searchMode}) =
      _LoadMorePages;
  const factory AdsEvent.like({required String adId}) = _Like;
}
