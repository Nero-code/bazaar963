import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class PageNotFoundScreen extends StatefulWidget {
  const PageNotFoundScreen({super.key, required this.path});
  final Uri path;

  @override
  State<PageNotFoundScreen> createState() => _PageNotFoundScreenState();
}

class _PageNotFoundScreenState extends State<PageNotFoundScreen> {
  @override
  void initState() {
    super.initState();
    handleError();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Page Not Found 404')));
  }

  Future<void> handleError() async {
    await launchUrl(widget.path, mode: LaunchMode.inAppWebView);
    await Future.delayed(const Duration(milliseconds: 500));
    // Use 'mounted' check to prevent errors if the user leaves the screen quickly
    if (mounted) {
      context.go(AppRoutes.home);
    }
  }
}
