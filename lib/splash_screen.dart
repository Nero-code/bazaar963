import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    context.read<AccountCubit>().checkAuthStatus();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.addStatusListener((status) {
      if (status.isCompleted) {
        Future.delayed(const Duration(seconds: 3), () => AppRouter.router.go(AppRoutes.home));
      }
    });
    _controller.addListener(() => setState(() {}));
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final l10n = AppLocalizations.of(context)!;
    // Future.delayed(const Duration(seconds: 3), () => AppRouter.router.go(AppRoutes.home));
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Opacity(
                opacity: _animation.value,
                child: Image(image: const AssetImage('images/logo.png'), width: screen.width * .5),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                spacing: 5,
                children: [
                  Text(
                    l10n.splashTitle,
                    style: TextStyle(color: AppColors.bluePrimary, fontSize: 20.0.sp, fontWeight: .bold),
                  ),
                  Text(
                    l10n.splashContent,
                    style: const TextStyle(color: AppColors.bluePrimary),
                    textAlign: .center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
