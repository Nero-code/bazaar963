import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginAlertDialog extends StatelessWidget {
  const LoginAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(Icons.key, size: 50),
      title: Text(l10n.login),
      content: Text(l10n.loginToUnlock),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(l10n.cancel, style: const TextStyle(fontSize: 12)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            context.push(AppRoutes.auth);
          },
          child: Text(l10n.login, style: const TextStyle(fontSize: 12)),
        ),
      ],
    );
  }
}
