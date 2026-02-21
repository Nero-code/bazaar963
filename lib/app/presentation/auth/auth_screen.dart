import 'package:bazaar963/app/presentation/auth/blocs/auth_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.email, this.code});

  final String? email;
  final String? code;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final email = TextEditingController();
  final code = TextEditingController();
  bool codeSent = false;

  @override
  void initState() {
    super.initState();
    if (widget.email != null) {
      email.text = widget.email!;
    }
    if (widget.code != null) {
      codeSent = true;
      code.text = widget.code!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (_, state) => state.maybeWhen(
          done: () {
            context.read<AccountCubit>().checkAuthStatus();
            context.pop();
            return null;
          },
          codeSent: () => codeSent = true,
          orElse: () => null,
        ),
        builder: (context, state) {
          return Center(
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width * .8,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Column(
                  mainAxisSize: .min,
                  spacing: 10,
                  children: [
                    TextField(
                      controller: email,
                      enabled: !codeSent,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'john.doe@gmail.com',
                        icon: const Icon(Icons.person),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    if (codeSent)
                      TextField(
                        controller: code,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        decoration: InputDecoration(
                          labelText: 'Code',
                          hintText: '000 000',
                          icon: const Icon(Icons.lock),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ElevatedButton.icon(
                      onPressed: state.when(
                        initial: () =>
                            () => registerEmail(context, email.text),
                        codeSent: () =>
                            () => verifyCode(context, email.text, code.text),
                        error: (f) => codeSent
                            ? () => verifyCode(context, email.text, code.text)
                            : () => registerEmail(context, email.text),
                        loading: () => null,
                        done: () => null,
                      ),
                      icon: state.maybeWhen(
                        loading: () => const SizedBox.square(
                          dimension: 10,
                          child: CircularProgressIndicator(strokeWidth: 1, strokeCap: .round),
                        ),
                        orElse: () => null,
                      ),
                      label: Text(l10n.loginBtn),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void registerEmail(BuildContext context, String email) =>
      context.read<AuthCubit>().registerEmail(email: email.trim().toLowerCase());

  void verifyCode(BuildContext context, String email, String code) =>
      context.read<AuthCubit>().verifyCode(email: email.trim().toLowerCase(), code: code);
}
