import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/home/blocs/banner/banner_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/home/widgets/auto_play_list.dart';
import 'package:bazaar963/app/presentation/home/widgets/quick_filter_widget.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/core/views/dialogs/language_dialog.dart';
import 'package:bazaar963/core/views/widgets/error_with_refresh_widget.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final spacing = 10.0.w;
  final _scrollController = ScrollController(); // Controller for the main scroll view

  bool canRequest = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    // Dispose both controllers and the timer
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  void _onScroll() {
    // Check if the user is at the end of the scroll view
    if (_scrollController.position.atEdge) {
      // The `atEdge` is true at both top and bottom, so we check pixels > 0
      // to only trigger at the bottom.
      if (_scrollController.position.pixels != 0) {
        final adsBloc = context.read<AdsBloc>();
        // Check if the blocs is not already loading to prevent duplicate requests
        final hasNotReachedMax =
            adsBloc.state.failure?.maybeWhen(noMoreContent: () => false, orElse: () => true) ?? true;
        if (hasNotReachedMax && adsBloc.state.status != AdsStatus.loading && canRequest) {
          canRequest = false;
          adsBloc.add(AdsEvent.loadMorePages(page: adsBloc.state.currentPage + 1));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final l10n = AppLocalizations.of(context)!;
    final account = context.watch<AccountCubit>();
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AdsBloc>().add(const AdsEvent.loadFirstPage());
        context.read<BannerCubit>().getBanners();
        canRequest = true;
      },
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.bluePrimary,
            centerTitle: true,
            title: const Text(
              'Bazaar963',
              style: TextStyle(color: Colors.white, fontWeight: .bold),
            ),
            bottom: PreferredSize(
              preferredSize: Size(1.sw, 50 + account.state.when(unauthenticated: () => 30, logged: () => 0)),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => context.push(AppRoutes.favs),
                        icon: const Icon(Icons.favorite),
                        color: AppColors.white,
                      ),
                      Expanded(
                        child: Material(
                          borderRadius: BorderRadius.circular(5),
                          child: InkWell(
                            onTap: () async {
                              await context.push(AppRoutes.search);
                              if (context.mounted) {
                                context.read<AdsBloc>().add(
                                  const AdsEvent.loadFirstPage(searchMode: false, filter: null),
                                );
                              }
                            },
                            borderRadius: BorderRadius.circular(5),
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                border: Border.all(width: .5, color: Colors.grey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.search, color: Colors.grey),
                                  SizedBox(width: spacing),
                                  Text(l10n.search, style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => showDialog(context: context, builder: (context) => const LanguageDialog()),
                        icon: const Icon(Icons.language),
                        color: AppColors.white,
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  account.state.when(
                    unauthenticated: () => PreferredSize(
                      preferredSize: Size(screen.width, 30),
                      child: Material(
                        color: Colors.amber.shade100,
                        child: InkWell(
                          onTap: () => context.push(AppRoutes.auth),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                const Icon(Icons.arrow_back),
                                const SizedBox(width: 5),
                                Text(l10n.loginToUnlock),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    logged: () => const SizedBox(),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: BlocBuilder<BannerCubit, BannerState>(
              builder: (context, state) => state.when(
                initial: () => const SizedBox(),
                loading: () => SizedBox(
                  height: .4.sw,
                  child: LoadingIndicator(size: 25.w),
                ),
                success: (banners) => banners.isEmpty ? const SizedBox() : AutoPlayList(banners: banners),
                failure: (failure) => SizedBox(
                  height: .4.sw,
                  child: ErrorWithRefreshWidget(
                    massage: failure.when(
                      noInternetConnection: () => l10n.noInternetConnection,
                      unexpectedError: () => l10n.unexpectedError,
                      noMoreContent: () => l10n.noMoreContent,
                      serverError: () => l10n.serverError,
                    ),
                    onRefresh: () => context.read<BannerCubit>().getBanners(),
                  ),
                ),
              ),
            ),
          ),
          // SliverToBoxAdapter(child: AutoPlayList(banners: [])),
          SliverToBoxAdapter(
            child: SizedBox(
              width: 1.sw,
              height: .25.sw,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  spacing: 5.w,
                  children: [
                    Expanded(
                      child: QuickFilterWidget(
                        title: rtl ? Category.motorcycles.ar : Category.motorcycles.en,
                        icon: const Icon(Icons.motorcycle, color: AppColors.bluePrimary),
                        onPressed: () => context.pushNamed(
                          AppRoutes.search,
                          queryParameters: const Filter(category: Category.motorcycles).toJson(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: QuickFilterWidget(
                        title: rtl ? Category.trucks.ar : Category.trucks.en,
                        icon: const Icon(Icons.fire_truck, color: AppColors.bluePrimary),
                        onPressed: () => context.pushNamed(
                          AppRoutes.search,
                          queryParameters: const Filter(category: Category.trucks).toJson(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: QuickFilterWidget(
                        icon: const Icon(Icons.directions_car, color: AppColors.bluePrimary),
                        title: rtl ? Category.passenger.ar : Category.passenger.en,
                        onPressed: () => context.pushNamed(
                          AppRoutes.search,
                          queryParameters: const Filter(category: Category.passenger).toJson(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          BlocBuilder<AdsBloc, AdsState>(
            buildWhen: (p, c) =>
                (c.currentPage == 1 && c.status == AdsStatus.failure) ||
                p.status == AdsStatus.loading ||
                (p.favIds.length != c.favIds.length),
            builder: (context, state) {
              if (state.status == AdsStatus.failure && state.currentPage == 1) {
                // check for empty ads
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      state.failure?.when(
                            noInternetConnection: () => l10n.noInternetConnection,
                            unexpectedError: () => l10n.unexpectedError,
                            noMoreContent: () => state.ads.isEmpty ? l10n.emptyList : l10n.noMoreContent,
                            serverError: () => l10n.serverError,
                          ) ??
                          l10n.unexpectedError,
                    ),
                  ),
                );
              }
              if (state.status == AdsStatus.loading && state.currentPage == 1) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (state.ads.isEmpty) {
                return SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(l10n.noAdsFound)));
              }
              canRequest = true;
              return SliverPadding(
                padding: const EdgeInsets.all(8.0),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 3 / 4,
                    mainAxisSpacing: spacing,
                    crossAxisSpacing: spacing,
                  ),
                  itemCount: state.ads.length,
                  itemBuilder: (context, index) =>
                      AdWidget(ad: state.ads[index], isFav: state.favIds.contains(state.ads[index].id.toString())),
                ),
              );
            },
          ),

          SliverToBoxAdapter(
            child: Container(
              width: screen.width,
              height: 50,
              alignment: Alignment.center,
              child: BlocBuilder<AdsBloc, AdsState>(
                builder: (context, state) {
                  // Show indicator if loading and it's not the first page.
                  if (state.status == AdsStatus.loading && state.currentPage > 1) {
                    return const LoadingIndicator();
                  }
                  // If there's a failure loading more, you could show an error here too
                  if (state.status == AdsStatus.failure && state.ads.isNotEmpty) {
                    return Text(l10n.noMoreContent);
                  }
                  return const SizedBox(); // Return an empty sliver otherwise
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
