import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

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
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 43 / 50, // 81.99%
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
          ),
          itemBuilder: (context, index) {
            return AdWidget(onTap: () {});
          },
        ),
      ),
    );
  }
}
