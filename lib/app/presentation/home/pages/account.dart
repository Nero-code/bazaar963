import 'package:bazaar963/app/presentation/blocs/language/language_cubit.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Icon(Icons.person, size: 80),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(labelText: l10n.name, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: l10n.dateOfBirth,
                  border: const OutlineInputBorder(),
                  suffixIcon: const Icon(Icons.calendar_month),
                ),
                readOnly: true,
                onTap: () async {
                  await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: l10n.gender, border: const OutlineInputBorder()),
                items: [
                  l10n.male,
                  l10n.female,
                  l10n.other,
                ].map((gender) => DropdownMenuItem(value: gender, child: Text(gender))).toList(),
                onChanged: (value) {},
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(labelText: l10n.phoneNumber, border: const OutlineInputBorder()),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: context.read<LanguageCubit>().state.locale.languageCode == 'ar' ? 'العربية' : 'English',
                decoration: InputDecoration(
                  labelText: l10n.language,
                  border: const OutlineInputBorder(),
                  prefixIcon: Icon(Icons.language),
                ),
                items: ['English', 'العربية'].map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
                onChanged: (value) {
                  if (value == 'English') {
                    context.read<LanguageCubit>().changeLanguage(Locale('en'));
                  } else {
                    context.read<LanguageCubit>().changeLanguage(Locale('ar'));
                  }
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(onPressed: () {}, label: Text(l10n.save), icon: const Icon(Icons.done)),
            ],
          ),
        ),
      ),
    );
  }
}
