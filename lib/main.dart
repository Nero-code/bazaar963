import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/blocs/language/language_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/my_packages/my_packages_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/banner/banner_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => AccountCubit(sl())..checkAuthStatus(), lazy: false),
          BlocProvider(create: (context) => ProfileCubit(sl())..getProfile(), lazy: false),
          BlocProvider(create: (context) => MyPackagesCubit(sl())..getMyPackage(), lazy: false),
          BlocProvider(create: (context) => LanguageCubit(sharedPreferences: sl())),
          BlocProvider(create: (context) => AdsBloc(sl())..add(const AdsEvent.loadFirstPage())),
          BlocProvider(create: (context) => BannerCubit(sl())..getBanners(), lazy: false),
        ],
        child: Builder(
          builder: (context) {
            return MaterialApp.router(
              title: 'Bazaar963',
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: AppColors.bluePrimary),
                fontFamily: 'Zain',
              ),
              debugShowCheckedModeBanner: kDebugMode,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: context.watch<LanguageCubit>().state.locale,
              routerConfig: AppRouter.router,
            );
          },
        ),
      ),
    );
  }
}
