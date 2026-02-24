import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/favs/blocs/favorites_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/views/widgets/login_check_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavsScreen extends StatefulWidget {
  const FavsScreen({super.key});

  @override
  State<FavsScreen> createState() => _FavsScreenState();
}

class _FavsScreenState extends State<FavsScreen> {
  final spacing = 10.0;

  final _scrollController = ScrollController();

  // Controller for the main scroll view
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
        final adsBloc = context.read<FavoritesCubit>();
        // Check if the blocs is not already loading to prevent duplicate requests
        final hasNotReachedMax =
            adsBloc.state.failure?.maybeWhen(noMoreContent: () => false, orElse: () => true) ?? true;
        if (hasNotReachedMax && adsBloc.state.status != FavoritesStatus.loading && canRequest) {
          adsBloc.loadMorePages();
          canRequest = false;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasAccount = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.favs)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing),
        child: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            if (!hasAccount) {
              return const Center(child: LoginCheckWidget());
            }
            if (state.status == .failure) {
              return Center(
                child: Text(
                  state.failure?.when(
                        noInternetConnection: () => l10n.noInternetConnection,
                        unexpectedError: () => l10n.unexpectedError,
                        noMoreContent: () => state.ads.isEmpty ? l10n.emptyList : l10n.noMoreContent,
                        serverError: () => l10n.serverError,
                      ) ??
                      l10n.unexpectedError,
                ),
              );
            }
            if (state.status == .loading && state.currentPage == 1) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.ads.isEmpty) {
              return Center(child: Text(l10n.noAdsFound));
            }
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3 / 4,
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
              ),
              itemCount: state.ads.length,
              itemBuilder: (context, index) {
                var ad = state.ads[index];
                return AdWidget(ad: ad, isFav: state.favIds.contains(ad.id.toString()));
              },
            );
          },
        ),
      ),
    );
  }
}
