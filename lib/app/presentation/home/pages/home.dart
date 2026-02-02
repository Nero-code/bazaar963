import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/home/widgets/auto_play_list.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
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
          adsBloc.add(AdsEvent.loadMorePages(page: adsBloc.state.currentPage));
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
    return CustomScrollView(
      controller: _scrollController, // Assign the controller here
      slivers: [
        SliverAppBar(
          pinned: true,
          title: Row(
            children: [
              IconButton(
                onPressed: () {
                  context.push(AppRoutes.favs);
                },
                icon: Icon(Icons.favorite),
              ),
              Expanded(
                child: Material(
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.search),
                    borderRadius: BorderRadius.circular(5),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(border: Border.all(width: .5), borderRadius: BorderRadius.circular(5)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search),
                          SizedBox(width: spacing),
                          Text(l10n.search),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottom: true
              ? PreferredSize(
                  preferredSize: Size(screen.width, 30),
                  child: Material(
                    color: Colors.amber.shade100,
                    child: InkWell(
                      onTap: () => context.push(AppRoutes.auth),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [Icon(Icons.arrow_back), SizedBox(width: 5), Text(l10n.loginToUnlock)],
                        ),
                      ),
                    ),
                  ),
                )
              : null,
        ),

        SliverToBoxAdapter(child: AutoPlayList(screen: screen)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {
                    context.push('${AppRoutes.search}?category=${Category.motorcycles.name}');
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
                        Icon(Icons.motorcycle),
                        SizedBox(height: 5),
                        Text(rtl ? Category.motorcycles.ar : Category.motorcycles.en),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    context.push('${AppRoutes.search}?category=${Category.trucks.name}');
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
                        Icon(Icons.fire_truck),
                        SizedBox(height: 5),
                        Text(rtl ? Category.trucks.ar : Category.trucks.en),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    context.push('${AppRoutes.search}?category=${Category.passenger.name}');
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
                        Icon(Icons.directions_car),
                        SizedBox(height: 5),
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
          buildWhen: (p, c) => p.status == AdsStatus.loading || p.status == AdsStatus.initial,
          builder: (context, state) {
            if (state.status == AdsStatus.failure && state.ads.isEmpty) {
              // check for empty ads
              return SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(state.failure.toString())));
            }
            if (state.status == AdsStatus.loading && state.currentPage == 1) {
              return SliverFillRemaining(hasScrollBody: false, child: Center(child: CircularProgressIndicator()));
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
                  childAspectRatio: 43 / 50,
                  mainAxisSpacing: spacing,
                  crossAxisSpacing: spacing,
                ),
                itemCount: state.ads.length,
                itemBuilder: (context, index) => AdWidget(onTap: () => context.push(AppRoutes.adDetailsPath('0'))),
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
                  return CircularProgressIndicator();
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
    );
  }
}
