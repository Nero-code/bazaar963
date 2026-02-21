import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/home/blocs/banner/banner_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/home/widgets/auto_play_list.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/core/views/dialogs/language_dialog.dart';
import 'package:bazaar963/core/views/widgets/error_with_refresh_widget.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final spacing = 10.0;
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
        // Check if the bloc is not already loading to prevent duplicate requests
        final hasNotReachedMax =
            adsBloc.state.failure?.maybeWhen(noMoreContent: () => false, orElse: () => true) ?? true;
        if (hasNotReachedMax && adsBloc.state.status != AdsStatus.loading && canRequest) {
          adsBloc.add(AdsEvent.loadMorePages(page: adsBloc.state.currentPage + 1));
          canRequest = false;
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
      },
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Row(
              children: [
                IconButton(
                  onPressed: () => context.push(AppRoutes.favs),
                  icon: const Icon(Icons.favorite),
                  color: AppColors.bluePrimary,
                ),
                Expanded(
                  child: Material(
                    child: InkWell(
                      onTap: () async {
                        await context.push(AppRoutes.search);
                        if (context.mounted) {
                          context.read<AdsBloc>().add(const AdsEvent.loadFirstPage(searchMode: false, filter: null));
                        }
                      },
                      borderRadius: BorderRadius.circular(5),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search),
                            SizedBox(width: spacing),
                            Text(l10n.search),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => showDialog(context: context, builder: (context) => const LanguageDialog()),
                  icon: const Icon(Icons.language),
                ),
              ],
            ),
            bottom: account.state.when(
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
                        children: [const Icon(Icons.arrow_back), const SizedBox(width: 5), Text(l10n.loginToUnlock)],
                      ),
                    ),
                  ),
                ),
              ),
              logged: () => null,
            ),
          ),

          SliverToBoxAdapter(
            child: BlocBuilder<BannerCubit, BannerState>(
              builder: (context, state) => state.when(
                initial: () => const SizedBox(),
                loading: () => const SizedBox(height: 100, child: LoadingIndicator(size: 25)),
                success: (banners) => AutoPlayList(banners: banners),
                failure: (failure) => SizedBox(
                  height: 100,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () async {
                      context.pushNamed(
                        AppRoutes.search,
                        queryParameters: const Filter(category: Category.motorcycles).toJson(),
                      );
                    },
                    borderRadius: BorderRadius.circular(5),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      width: screen.width * .3,
                      decoration: BoxDecoration(
                        border: Border.all(width: 0.5, color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.motorcycle, color: AppColors.bluePrimary),
                          const SizedBox(height: 5),
                          Text(rtl ? Category.motorcycles.ar : Category.motorcycles.en),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      context.pushNamed(
                        AppRoutes.search,
                        queryParameters: const Filter(category: Category.trucks).toJson(),
                      );
                    },
                    borderRadius: BorderRadius.circular(5),
                    child: Ink(
                      padding: const EdgeInsets.all(8),
                      width: screen.width * .3,
                      decoration: BoxDecoration(
                        border: Border.all(width: 0.5, color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.fire_truck, color: AppColors.bluePrimary),
                          const SizedBox(height: 5),
                          Text(rtl ? Category.trucks.ar : Category.trucks.en),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      context.pushNamed(
                        AppRoutes.search,
                        queryParameters: const Filter(category: Category.passenger).toJson(),
                      );
                    },
                    borderRadius: BorderRadius.circular(5),
                    child: Ink(
                      padding: const EdgeInsets.all(8),
                      width: screen.width * .3,
                      decoration: BoxDecoration(
                        border: Border.all(width: 0.5, color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.directions_car, color: AppColors.bluePrimary),
                          const SizedBox(height: 5),
                          Text(rtl ? Category.passenger.ar : Category.passenger.en),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: spacing)),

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
                    return const CircularProgressIndicator();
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
