import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginCheckWidget extends StatelessWidget {
  const LoginCheckWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(l10n.loginToUnlock),
          ElevatedButton.icon(
            onPressed: () => context.push(AppRoutes.auth),
            label: Text(l10n.login),
            icon: const Icon(Icons.arrow_back),
          ),
        ],
      ),
    );
  }
}
