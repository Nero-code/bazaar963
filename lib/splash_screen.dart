import 'package:bazaar963/app/router/router.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    Future.delayed(Duration(seconds: 2), () => AppRouter.router.go(AppRoutes.home));
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image(image: AssetImage('images/logo.png'), width: screen.width * .5),
      ),
    );
  }
}
