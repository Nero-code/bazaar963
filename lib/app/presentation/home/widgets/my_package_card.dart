import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MyPackageCard extends StatelessWidget {
  const MyPackageCard({super.key, required this.package});
  final Package package;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screen = MediaQuery.sizeOf(context);
    return Padding(
      padding: const .all(8),
      child: Container(
        // height: screen.width * .25,
        width: screen.width,
        padding: const .all(8),
        decoration: BoxDecoration(
          borderRadius: .circular(10),
          color: Colors.transparent,
          border: .all(color: Colors.grey),
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              mainAxisAlignment: .spaceBetween,
              spacing: 10,
              children: [Text('${l10n.posts}: ${package.posts}'), Text('${l10n.stars}: ${package.stars}')],
            ),
            Column(
              mainAxisAlignment: .spaceBetween,
              mainAxisSize: .min,
              spacing: 10,
              children: [
                Text('${l10n.expirationDate}: ${DateFormat('d/M/y').format(package.expirationDate)}'),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const .symmetric(horizontal: 8.0),
                      child: Text(l10n.buyMore, style: const TextStyle(color: Colors.blue)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
