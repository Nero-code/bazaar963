import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/home/blocs/requests/requests_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/publish_request_widget.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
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
          reqCubit.getRequests(page: reqCubit.state.page + 1);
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
            onRefresh: () async => await context.read<RequestsCubit>().getRequests(),
            child: BlocBuilder<RequestsCubit, RequestsState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: .min,
                      children: [
                        Text(
                          state.failure?.when(
                                noInternetConnection: () => l10n.noInternetConnection,
                                unexpectedError: () => l10n.unexpectedError,
                                noMoreContent: () => l10n.noMoreContent,
                                serverError: () => l10n.serverError,
                              ) ??
                              l10n.unexpectedError,
                        ),
                        IconButton(
                          onPressed: () => context.read<RequestsCubit>().getRequests(),
                          icon: Icon(Icons.refresh),
                        ),
                      ],
                    ),
                  );
                }
                if (state.requests.isEmpty) {
                  return Center(child: Text(l10n.noAdsFound));
                }
                return ListView(children: state.requests.map((e) => PublishRequestWidget()).toList());
              },
            ),
          );
        },
      ),
    );
  }
}
