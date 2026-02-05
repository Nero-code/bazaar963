import 'package:bazaar963/app/presentation/blocs/language/language_cubit.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageDialog extends StatelessWidget {
  const LanguageDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.language),
      content: DropdownButtonFormField<String>(
        initialValue: context.read<LanguageCubit>().state.locale.languageCode == 'ar' ? 'العربية' : 'English',
        decoration: InputDecoration(
          labelText: l10n.language,
          border: OutlineInputBorder(borderRadius: .circular(15)),
          prefixIcon: const Icon(Icons.language),
        ),
        items: ['English', 'العربية'].map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
        onChanged: (value) {
          if (value == 'English') {
            context.read<LanguageCubit>().changeLanguage(const Locale('en'));
          } else {
            context.read<LanguageCubit>().changeLanguage(const Locale('ar'));
          }
        },
      ),
    );
  }
}
