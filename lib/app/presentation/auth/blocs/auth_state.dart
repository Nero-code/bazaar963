part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.codeSent() = _CodeSent;
  const factory AuthState.done() = _Done;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.error({required AuthFailure failure}) = _Error;
}
