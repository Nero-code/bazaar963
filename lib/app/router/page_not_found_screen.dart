import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PageNotFoundScreen extends StatelessWidget {
  const PageNotFoundScreen({super.key, required this.path});
  final Uri path;
  @override
  Widget build(BuildContext context) {
    handleError();
    return const Scaffold(body: Center(child: Text('Page Not Found 404')));
  }

  void handleError() async {
    launchUrl(path);
    AppRouter.router.go(AppRoutes.home);
  }
}
