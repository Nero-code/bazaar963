import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'language_cubit.freezed.dart';
part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  final SharedPreferences _sharedPreferences;

  LanguageCubit({required SharedPreferences sharedPreferences})
    : _sharedPreferences = sharedPreferences,
      super(LanguageState.current(locale: Locale(sharedPreferences.getString('language') ?? 'ar')));

  void changeLanguage(Locale locale) async {
    await _sharedPreferences.setString('language', locale.languageCode);
    emit(LanguageState.current(locale: locale));
  }
}
