import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/ad_details/ad_details_screen.dart';
import 'package:bazaar963/app/presentation/ad_details/blocs/ad_details_cubit.dart';
import 'package:bazaar963/app/presentation/auth/auth_screen.dart';
import 'package:bazaar963/app/presentation/auth/blocs/auth_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/favs/blocs/favorites_cubit.dart';
import 'package:bazaar963/app/presentation/favs/favs_screen.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/app/presentation/home/pages/account.dart';
import 'package:bazaar963/app/presentation/home/pages/home.dart';
import 'package:bazaar963/app/presentation/home/pages/my_ads.dart';
import 'package:bazaar963/app/presentation/publish/blocs/publish/publish_cubit.dart';
import 'package:bazaar963/app/presentation/publish/publish_screen.dart';
import 'package:bazaar963/app/presentation/search/search_screen.dart';
import 'package:bazaar963/app/router/page_not_found_screen.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:bazaar963/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: AppRoutes.splash,
    errorBuilder: (context, state) => PageNotFoundScreen(path: state.uri),
    redirect: (context, state) async {
      // // final isLoggedIn = context.read<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
      // final packBloc = context.read<MyPackagesCubit>()..getMyPackage();
      // final packState = (await packBloc.stream.skip(1).first).when(
      //   initial: () => false,
      //   loading: () => false,
      //   success: (pack) => pack.posts > 0,
      //   failure: (failure) => false,
      // );
      //
      // final location = state.uri.path;
      // final queryParams = state.uri.queryParameters;
      //
      // if (location == AppRoutes.editMyAds()) {
      //   if (queryParams.containsKey('id') && queryParams['id'] == '0' && packState) {
      //     return location;
      //   }
      // }
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashScreen()),
      // --- 1. The StatefulShellRoute ---
      // This is the main configuration for your shell navigation.
      StatefulShellRoute.indexedStack(
        // The builder for your shell UI.
        builder: (context, state, navigationShell) {
          final locale = AppLocalizations.of(context)!;
          final hasAccount = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
          return Scaffold(
            body: navigationShell,
            floatingActionButtonLocation: .startFloat,
            floatingActionButton: navigationShell.currentIndex == 0 && hasAccount
                ? FloatingActionButton.extended(
                    onPressed: () => context.push(AppRoutes.editMyAds()),
                    label: Text(locale.addAd, style: const TextStyle(fontWeight: .bold)),
                    icon: const Icon(Icons.add),
                  )
                : null,
            bottomNavigationBar: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) {
                // Use the goBranch method to navigate to the different branches.
                // The `initialLocation` argument is true if you want to pop to the top of the stack.
                navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
              },
              indicatorColor: AppColors.orangeSecondary.withAlpha(100),
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.add, color: AppColors.bluePrimary),
                  label: locale.myAds,
                  selectedIcon: const Icon(Icons.add, color: AppColors.orangePrimary),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.home, color: AppColors.bluePrimary),
                  label: locale.home,
                  selectedIcon: const Icon(Icons.home, color: AppColors.orangePrimary),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.person, color: AppColors.bluePrimary),
                  label: locale.account,
                  selectedIcon: const Icon(Icons.person, color: AppColors.orangePrimary),
                ),
              ],
            ),
          );
        },

        // Define the branches (tabs) for your shell.
        branches: [
          // Branch for the second tab (My Ads).
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.myAds, builder: (context, state) => const MyAdsPage())],
          ),

          // Branch for the first tab (Home).
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.home, builder: (context, state) => const HomePage())],
          ),

          // Branch for the third tab (Account).
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => BlocProvider(
                  lazy: false,
                  create: (context) => ProfileCubit(sl())..getProfile(),
                  child: const AccountPage(),
                ),
              ),
            ],
          ),
        ],
      ),

      // --- 2. Top-level routes outside the shell ---
      // These routes will cover the entire screen, not showing the BottomNavigationBar.
      GoRoute(
        path: AppRoutes.adDetailsPath(':id'),
        builder: (context, state) => BlocProvider(
          create: (context) => AdDetailsCubit(sl())..getAdDetails(state.pathParameters['id']!),
          child: AdDetailsScreen(slug: state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: AppRoutes.editMyAds(id: ':id'),
        builder: (context, state) => BlocProvider(
          lazy: false,
          create: (context) => PublishCubit(sl()),
          child: PublishScreen(idOfCurrentPosting: state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: AppRoutes.auth,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          final code = state.uri.queryParameters['code'];

          return BlocProvider(
            create: (context) => AuthCubit(sl()),
            child: AuthScreen(email: email, code: code),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.favs,
        builder: (context, state) {
          return BlocProvider(create: (context) => FavoritesCubit(sl())..loadFirstPage(), child: const FavsScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.search,
        name: AppRoutes.search,
        builder: (context, state) {
          final filter = state.uri.queryParameters['category'];
          Filter? f = Filter(
            category: Category.values.firstWhere((e) => e.name == filter, orElse: () => Category.notSpecified),
          );
          return SearchScreen(filter: f);
        },
      ),
      // GoRoute(
      //   path: AppRoutes.packages,
      //   builder:
      // ),
    ],
  );
}

// --- Route Names ---
abstract class AppRoutes {
  static const splash = '/';
  static const home = '/ads';
  // static const adDetails = '/ads/:id';
  static String adDetailsPath(String id) => '/ads/$id';
  static const myAds = '/my-ads';
  static String editMyAds({String id = '0'}) => '/my-ads/$id';

  static const account = '/account';
  static const auth = '/auth';
  static String authQueryParams(Map<String, String> params) =>
      '/auth?${params.entries.map((e) => "${e.key}=${e.value}").join('&')}';
  static const profile = 'profile';

  static const favs = '/favs';
  static const search = '/search';

  static const packages = '/packages';
}
