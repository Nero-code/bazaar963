part of 'language_cubit.dart';

@freezed
abstract class LanguageState with _$LanguageState {
  const factory LanguageState.current({required Locale locale}) = _Current;
}
