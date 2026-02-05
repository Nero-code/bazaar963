part of 'account_cubit.dart';

@freezed
class AccountState with _$AccountState {
  const factory AccountState.unauthenticated() = _Unauthenticated;
  const factory AccountState.logged() = _Logged;
}
