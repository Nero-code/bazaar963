import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/my_packages/my_packages_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/requests/requests_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/my_package_card.dart';
import 'package:bazaar963/app/presentation/home/widgets/publish_item.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/core/views/widgets/login_check_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MyAdsPage extends StatefulWidget {
  const MyAdsPage({super.key});

  @override
  State<MyAdsPage> createState() => _MyAdsPageState();
}

class _MyAdsPageState extends State<MyAdsPage> {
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
        final reqCubit = context.read<RequestsCubit>();
        // Check if the blocs is not already loading to prevent duplicate requests
        final hasNotReachedMax =
            reqCubit.state.failure?.maybeWhen(noMoreContent: () => false, orElse: () => true) ?? true;
        if (hasNotReachedMax && reqCubit.state.isLoading && canRequest) {
          reqCubit.loadMoreRequests(page: reqCubit.state.page + 1);
          canRequest = false;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Builder(
      builder: (context) {
        final hasAccount = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
        final hasProfile = context.watch<ProfileCubit>().state.profile != null;
        if (!hasAccount) {
          return const LoginCheckWidget();
        }
        if (!hasProfile) {
          return Center(child: Text(l10n.profileNotSet));
        }
        return RefreshIndicator(
          onRefresh: () {
            context.read<RequestsCubit>().getRequests();
            context.read<MyPackagesCubit>().getMyPackage();
            return Future.value();
          },
          child: BlocBuilder<RequestsCubit, RequestsState>(
            builder: (context, state) => SafeArea(
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: BlocBuilder<MyPackagesCubit, MyPackagesState>(
                      builder: (context, state) => state.maybeWhen(
                        orElse: () => const LoadingIndicator(),
                        success: (pack) => MyPackageCard(package: pack),
                        failure: (failure) => Center(
                          child: failure.when(
                            noInternetConnection: () => Text(l10n.noInternetConnection),
                            unexpectedError: () => Text(l10n.unexpectedError),
                            serverError: () => Text(l10n.serverError),
                            noPackAvailable: () => Row(
                              children: [
                                Text(l10n.noPackAvailable),
                                TextButton(onPressed: () {}, child: Text(l10n.buy)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (state.isLoading) const SliverFillRemaining(child: LoadingIndicator()),

                  if (state.hasError)
                    SliverToBoxAdapter(
                      child: Center(
                        child: Column(
                          mainAxisSize: .min,
                          children: [
                            Text(
                              state.failure?.when(
                                    noInternetConnection: () => l10n.noInternetConnection,
                                    unexpectedError: () => l10n.unexpectedError,
                                    noMoreContent: () => l10n.noMoreContent,
                                    serverError: () => l10n.serverError,
                                    requestClosed: () => l10n.cannotEditRequest,
                                  ) ??
                                  l10n.unexpectedError,
                            ),
                            // IconButton(
                            //   onPressed: () => context.read<RequestsCubit>().getRequests(),
                            //   icon: const Icon(Icons.refresh),
                            // ),
                          ],
                        ),
                      ),
                    ),

                  if (state.requests.isEmpty && !state.isLoading && !state.hasError)
                    SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(l10n.noAdsFound))),

                  SliverList(
                    delegate: SliverChildListDelegate(
                      state.requests
                          .map(
                            (e) => PublishItemWidget(
                              item: e,
                              onTap: () async {
                                final hasChanged = await context.push<bool>(AppRoutes.editMyAds(id: '${e.ad.id}'));
                                context.read<RequestsCubit>().getRequests();

                                final boostState = await context.read<RequestsCubit>().stream.firstWhere(
                                  (state) => !state.isLoading,
                                );

                                if (context.mounted) {
                                  if (boostState.hasError) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          boostState.failure?.when(
                                                noMoreContent: () => l10n.noMoreContent,
                                                noInternetConnection: () => l10n.noInternetConnection,
                                                serverError: () => l10n.serverError,
                                                unexpectedError: () => l10n.unexpectedError,
                                                requestClosed: () => l10n.requestClosed,
                                              ) ??
                                              '???',
                                          style: const TextStyle(color: Colors.white),
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  } else if (hasChanged ?? false) {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text(l10n.adChangesSaved),
                                        content: Text(l10n.adChangesSavedContent),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.of(context).pop(),
                                            child: Text(l10n.ok),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                }
                                if (context.mounted) {
                                  context.read<MyPackagesCubit>().getMyPackage();
                                  context.read<RequestsCubit>().getRequests();
                                }
                              },
                              onBoost: () async {
                                final hasStars = context.read<MyPackagesCubit>().state.maybeWhen(
                                  success: (pack) => pack.stars > 0,
                                  orElse: () => false,
                                );
                                if (e.canBoost && hasStars) {
                                  context.read<MyPackagesCubit>().getMyPackage();
                                  context.read<RequestsCubit>().boostAd(id: e.ad.id);
                                  final boostState = await context.read<RequestsCubit>().stream.firstWhere(
                                    (s) => !s.isLoading,
                                  );

                                  if (context.mounted) {
                                    if (boostState.hasError) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            boostState.failure?.when(
                                                  noMoreContent: () => l10n.noMoreContent,
                                                  noInternetConnection: () => l10n.noInternetConnection,
                                                  serverError: () => l10n.serverError,
                                                  unexpectedError: () => l10n.unexpectedError,
                                                  requestClosed: () => l10n.requestClosed,
                                                ) ??
                                                '???',
                                            style: const TextStyle(color: Colors.white),
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    } else {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: Text(l10n.adBoosted),
                                          content: Text(l10n.adBoostedDescription),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: Text(l10n.ok),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  }
                                }
                              },
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
