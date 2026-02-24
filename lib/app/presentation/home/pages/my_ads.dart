import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/my_packages/my_packages_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/profile/profile_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/requests/requests_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/my_package_card.dart';
import 'package:bazaar963/app/presentation/home/widgets/publish_item.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/core/views/widgets/login_check_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
                    delegate: SliverChildListDelegate(state.requests.map((e) => PublishItemWidget(item: e)).toList()),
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
