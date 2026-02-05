import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/blocs/language/language_cubit.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AccountCubit(sl())..checkAuthStatus(), lazy: false),
        BlocProvider(create: (context) => LanguageCubit(sharedPreferences: sl())),
        BlocProvider(create: (context) => AdsBloc(sl())..add(AdsEvent.loadFirstPage())),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            title: 'Bazaar963',
            theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.blue)),
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: context.watch<LanguageCubit>().state.locale,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
