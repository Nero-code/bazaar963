import 'package:freezed_annotation/freezed_annotation.dart';

part 'publish_failures.freezed.dart';

@freezed
abstract class PublishFailure with _$PublishFailure {
  const factory PublishFailure.noMoreContent() = _NoMoreContent;
  const factory PublishFailure.noInternetConnection() = _NoInternetConnection;
  const factory PublishFailure.serverError() = _ServerError;
  const factory PublishFailure.unexpectedError() = _UnexpectedError;
  const factory PublishFailure.requestClosed() = _RequestClosed;
}
