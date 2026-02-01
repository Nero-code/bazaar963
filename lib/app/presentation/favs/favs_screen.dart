import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavsScreen extends StatelessWidget {
  const FavsScreen({super.key});

  final spacing = 10.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.favs)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing),
        child: BlocBuilder<AdsBloc, AdsState>(
          builder: (context, state) {
            if (state.status == .failure) {
              return Center(child: Text(state.failure.toString()));
            }
            if (state.status == .loading && state.currentPage == 1) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.ads.isEmpty) {
              return Center(child: Text('Nothing to show'));
            }
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 43 / 50, // 81.99%
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
              ),
              itemBuilder: (context, index) {
                return AdWidget(onTap: () {});
              },
            );
          },
        ),
      ),
    );
  }
}
