import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogoutAlertDialog extends StatelessWidget {
  const LogoutAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(Icons.logout, size: 50),
      title: Text(l10n.logoutQuestion),
      content: Text(l10n.areYouSureYouWantToLogout),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<AccountCubit>().logout();
            Navigator.pop(context);
          },
          child: Text(l10n.logout),
        ),
      ],
    );
  }
}
