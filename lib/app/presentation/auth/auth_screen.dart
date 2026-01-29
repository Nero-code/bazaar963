import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.credentials});

  final String? credentials;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final email = TextEditingController();
  final code = TextEditingController();
  bool codeSent = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width * .8,
          child: Column(
            mainAxisSize: .min,
            spacing: 10,
            children: [
              Text('Login'),
              TextField(
                controller: email,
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
                child: Text('login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
