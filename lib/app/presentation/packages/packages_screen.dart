import 'package:bazaar963/app/presentation/packages/blocs/bundles_cubit.dart';
import 'package:bazaar963/app/presentation/packages/widgets/ads_bundle.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/views/widgets/error_with_refresh_widget.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackagesScreen extends StatelessWidget {
  const PackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.buy + l10n.posts)),
      body: BlocBuilder<BundlesCubit, BundlesState>(
        builder: (context, state) => state.when(
          initial: () => const SizedBox(),
          loading: () => const LoadingIndicator(),
          success: (bundles) {
            if (bundles.isEmpty) return Center(child: Text(l10n.noPackages));
            return ListView(children: bundles.map((e) => AdsBundle(bundle: e)).toList());
          },
          failure: (failure) => ErrorWithRefreshWidget(
            onRefresh: () => context.read<BundlesCubit>().getBundles(),
            massage: failure.when(
              noInternetConnection: () => l10n.noInternetConnection,
              unexpectedError: () => l10n.unexpectedError,
              noMoreContent: () => l10n.noMoreContent,
              serverError: () => l10n.serverError,
            ),
          ),
        ),
      ),
    );
  }
}
