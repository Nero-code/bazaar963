import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/requests/requests_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/publish_item.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:bazaar963/core/views/widgets/login_check_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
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
        // Check if the bloc is not already loading to prevent duplicate requests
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
    return BlocProvider(
      lazy: false,
      create: (context) => RequestsCubit(sl())..getRequests(),
      child: Builder(
        builder: (context) {
          final hasAccount = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
          if (!hasAccount) {
            return const LoginCheckWidget();
          }
          return RefreshIndicator(
            onRefresh: () => context.read<RequestsCubit>().getRequests(),
            child: BlocBuilder<RequestsCubit, RequestsState>(
              builder: (context, state) => SafeArea(
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    // SliverToBoxAdapter(
                    //   child: BlocBuilder<MyPackagesCubit, MyPackagesState>(
                    //     builder: (context, state) => state.maybeWhen(
                    //       orElse: () => const LoadingIndicator(),
                    //       failure: (failure) => Center(
                    //         child: failure.when(
                    //           noInternetConnection: () => Text(l10n.noInternetConnection),
                    //           unexpectedError: () => Text(l10n.unexpectedError),
                    //           serverError: () => Text(l10n.serverError),
                    //           noPackAvailable: () => Row(
                    //             children: [
                    //               Text(l10n.noPackAvailable),
                    //               TextButton(onPressed: () {}, child: Text(l10n.buy)),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //       success: (pack) => MyPackageCard(
                    //         package: Package(posts: 1, stars: 2, expirationDate: DateTime.now().add(Duration(days: 7))),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    if (state.isLoading) const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),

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
                              IconButton(
                                onPressed: () => context.read<RequestsCubit>().getRequests(),
                                icon: const Icon(Icons.refresh),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (state.requests.isEmpty) SliverToBoxAdapter(child: Center(child: Text(l10n.noAdsFound))),

                    SliverList(
                      delegate: SliverChildListDelegate(state.requests.map((e) => PublishItemWidget(item: e)).toList()),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
