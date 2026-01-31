import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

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
      body: Center(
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
                    icon: Icon(Icons.person),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                if (codeSent)
                  TextField(
                    controller: code,
                    decoration: InputDecoration(
                      labelText: 'Code',
                      icon: Icon(Icons.lock),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: handle login and verify logic
                    setState(() {
                      codeSent = !codeSent;
                    });
                  },
                  child: Text(l10n.loginBtn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
