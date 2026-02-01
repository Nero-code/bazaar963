part of 'ads_bloc.dart';

@freezed
abstract class AdsEvent with _$AdsEvent {
  const factory AdsEvent.loadFirstPage({Filter? filter}) = _LoadFirstPage;
  const factory AdsEvent.loadMorePages({required int page, Filter? filter}) = _LoadMorePages;
  const factory AdsEvent.like({required String adId}) = _Like;
}
