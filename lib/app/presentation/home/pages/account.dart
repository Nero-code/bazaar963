import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/core/errors/profile_failures.dart';
import 'package:bazaar963/core/views/dialogs/logout_alert_dialog.dart';
import 'package:bazaar963/core/views/widgets/login_check_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final _formKey = GlobalKey<FormState>();
  final birthControl = TextEditingController();

  Profile _profile = Profile.create();
  DateTime? dateOfBirth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    final hasAccount = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
    if (!hasAccount) {
      return const Center(child: LoginCheckWidget());
    }
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.isError && (state.failure?.whenOrNull(noProfileFound: () => false) ?? true)) {
          return Center(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  state.failure!.when(
                    noInternetConnection: () => l10n.noInternetConnection,
                    unexpectedError: () => l10n.unexpectedError,
                    noProfileFound: () => l10n.notSpecified,
                    serverError: () => l10n.serverError,
                  ),
                ),
                IconButton(onPressed: () => context.read<ProfileCubit>().getProfile(), icon: const Icon(Icons.refresh)),
              ],
            ),
          );
        }
        if (state.profile != null) {
          _profile = state.profile!;
          if (dateOfBirth == null) {
            birthControl.text = intl.DateFormat('d/M/y').format(_profile.birthDate);
          }
        }
        return SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 16.w,
                  children: [
                    Row(
                      children: [
                        const Expanded(child: SizedBox()),
                        Expanded(
                          flex: 8,
                          child: Icon(Icons.person, size: 80.r, color: const Color(0xFFDADADA)),
                        ),
                        Expanded(
                          child: IconButton(
                            onPressed: () {
                              showDialog(context: context, builder: (context) => const LogoutAlertDialog());
                            },
                            icon: const Icon(Icons.logout),
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),

                    TextFormField(
                      initialValue: _profile.name,
                      decoration: InputDecoration(labelText: l10n.name, border: const OutlineInputBorder()),
                      validator: (value) => value?.isEmpty ?? true ? l10n.nameIsRequired : null,
                      onSaved: (newValue) => _profile = _profile.copyWith(name: newValue!),
                    ),

                    TextFormField(
                      controller: birthControl,
                      decoration: InputDecoration(
                        labelText: l10n.dateOfBirth,
                        border: const OutlineInputBorder(),
                        suffixIcon: const Icon(Icons.calendar_month),
                      ),
                      readOnly: true,
                      onTap: () async {
                        dateOfBirth = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                        print('Date Selected: $dateOfBirth');
                        if (dateOfBirth != null) {
                          _profile = _profile.copyWith(birthDate: dateOfBirth!);
                          birthControl.text = intl.DateFormat('d/M/y').format(dateOfBirth!);
                        }
                        setState(() {});
                      },
                      validator: (value) => value?.isEmpty ?? true ? l10n.birthDateIsRequired : null,
                      onSaved: (newValue) =>
                          _profile = _profile.copyWith(birthDate: intl.DateFormat('d/M/y').parse(newValue!)),
                    ),

                    TextFormField(
                      initialValue: _profile.phoneNumber,
                      decoration: InputDecoration(labelText: l10n.phoneNumber, border: const OutlineInputBorder()),
                      keyboardType: TextInputType.phone,
                      validator: (value) => value?.isEmpty ?? true ? l10n.phoneNumberIsRequired : null,
                      onSaved: (newValue) => _profile = _profile.copyWith(phoneNumber: newValue!),
                    ),

                    TextFormField(
                      initialValue: _profile.phoneNumber2,
                      decoration: InputDecoration(
                        labelText: '${l10n.phoneNumber} 2',
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      onSaved: (newValue) => _profile = _profile.copyWith(phoneNumber2: newValue),
                    ),

                    DropdownButtonFormField<Gender>(
                      initialValue: _profile.gender,
                      decoration: InputDecoration(labelText: l10n.gender, border: const OutlineInputBorder()),
                      items: <Gender>[.male, .female, .notSpecified]
                          .map((gender) => DropdownMenuItem(value: gender, child: Text(rtl ? gender.ar : gender.en)))
                          .toList(),
                      onChanged: (Gender? value) {},
                      onSaved: (newValue) => _profile = _profile.copyWith(gender: newValue!),
                    ),

                    DropdownButtonFormField<SellerType>(
                      initialValue: _profile.sellerType,
                      decoration: InputDecoration(labelText: l10n.sellerType, border: const OutlineInputBorder()),
                      items: <SellerType>[.owner, .broker, .agency, .notSpecified]
                          .map((seller) => DropdownMenuItem(value: seller, child: Text(rtl ? seller.ar : seller.en)))
                          .toList(),
                      onChanged: (SellerType? value) {},
                      onSaved: (newValue) => _profile = _profile.copyWith(sellerType: newValue!),
                    ),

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
    );
  }
}
