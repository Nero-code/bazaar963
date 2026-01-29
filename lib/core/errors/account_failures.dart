import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_failures.freezed.dart';

@freezed
abstract class AccountFailure with _$AccountFailure {
  const factory AccountFailure.unauthenticated() = _Unauthenticated;
  const factory AccountFailure.noProfile() = _NoProfile;
}
