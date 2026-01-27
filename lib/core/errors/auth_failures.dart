import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_failures.freezed.dart';

@freezed
abstract class AuthFailure with _$AuthFailure {
  const factory AuthFailure.noInternetConnection() = _NoInternetConnection;
  const factory AuthFailure.unexpectedError() = _UnexpectedError;
  const factory AuthFailure.invalidEmail() = _InvalidEmail;
  const factory AuthFailure.invalidCode() = _InvalidCode;
}
