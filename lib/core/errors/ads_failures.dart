import 'package:freezed_annotation/freezed_annotation.dart';

part 'ads_failures.freezed.dart';

@freezed
abstract class AdsFailure with _$AdsFailure {
  const factory AdsFailure.noInternetConnection() = _NoInternetConnection;
  const factory AdsFailure.unexpectedError() = _UnexpectedError;
  const factory AdsFailure.noMoreContent() = _NoMoreContent;
  const factory AdsFailure.serverError() = _ServerError;
}
