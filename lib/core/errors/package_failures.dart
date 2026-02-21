import 'package:freezed_annotation/freezed_annotation.dart';

part 'package_failures.freezed.dart';

@freezed
class PackageFailure with _$PackageFailure {
  const factory PackageFailure.noInternetConnection() = _NoInternetConnection;
  const factory PackageFailure.unexpectedError() = _UnexpectedError;
  const factory PackageFailure.serverError() = _ServerError;
  const factory PackageFailure.noPackAvailable() = _NoPackAvailable;
}
