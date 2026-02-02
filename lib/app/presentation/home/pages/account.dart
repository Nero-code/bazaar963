import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/language/language_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final _formKey = GlobalKey<FormState>();

  Profile _profile = Profile.create();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return BlocProvider(
      lazy: false,
      create: (context) => ProfileCubit(sl()),
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.isError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.errorProfileUpdate)));
          }
          if (state.profile != null) {
            _profile = state.profile!;
          }
          return SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Icon(Icons.person, size: 80),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: InputDecoration(labelText: l10n.name, border: const OutlineInputBorder()),
                        validator: (value) => value?.isEmpty ?? true ? l10n.nameIsRequired : null,
                        onSaved: (newValue) => _profile = _profile.copyWith(name: newValue!),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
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
                        validator: (value) => value?.isEmpty ?? true ? l10n.birthDateIsRequired : null,
                        onSaved: (newValue) => _profile = _profile.copyWith(birthDate: DateTime.parse(newValue!)),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<Gender>(
                        decoration: InputDecoration(labelText: l10n.gender, border: const OutlineInputBorder()),
                        items: [Gender.male, Gender.female, Gender.other]
                            .map((gender) => DropdownMenuItem(value: gender, child: Text(rtl ? gender.ar : gender.en)))
                            .toList(),
                        onChanged: (value) {},
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        decoration: InputDecoration(labelText: l10n.phoneNumber, border: const OutlineInputBorder()),
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: context.read<LanguageCubit>().state.locale.languageCode == 'ar'
                            ? 'العربية'
                            : 'English',
                        decoration: InputDecoration(
                          labelText: l10n.language,
                          border: const OutlineInputBorder(),
                          prefixIcon: Icon(Icons.language),
                        ),
                        items: [
                          'English',
                          'العربية',
                        ].map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
                        onChanged: (value) {
                          if (value == 'English') {
                            context.read<LanguageCubit>().changeLanguage(Locale('en'));
                          } else {
                            context.read<LanguageCubit>().changeLanguage(Locale('ar'));
                          }
                        },
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) {
                            return;
                          }
                          _formKey.currentState!.save();
                          context.read<ProfileCubit>().saveProfile(_profile);
                        },
                        label: Text(l10n.save),
                        icon: const Icon(Icons.done),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
