import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_failures.freezed.dart';

@freezed
abstract class ProfileFailure with _$ProfileFailure {
  const factory ProfileFailure.noInternetConnection() = _NoInternetConnection;
  const factory ProfileFailure.unexpectedError() = _UnexpectedError;
  const factory ProfileFailure.noProfileFound() = _NoProfileFound;
  const factory ProfileFailure.serverError() = _ServerError;
}
