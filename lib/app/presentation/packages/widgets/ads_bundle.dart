import 'package:bazaar963/app/domain/entities/bundle.dart';
import 'package:bazaar963/app/presentation/packages/widgets/buy_more_ads_dialog.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class AdsBundle extends StatelessWidget {
  const AdsBundle({super.key, required this.bundle});

  final Bundle bundle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: Material(
        color: Colors.white,
        borderRadius: .circular(15.r),
        child: InkWell(
          // onTap: () => launchUrl(Uri.parse(AppRoutes.telegram)),
          onTap: () => showDialog(context: context, builder: (context) => const BuyMoreAdsDialog()),
          borderRadius: .circular(15.r),
          child: Container(
            padding: .all(12.w),
            decoration: BoxDecoration(
              borderRadius: .circular(15.r),
              color: Colors.transparent,
              border: .all(width: .5.w, color: Colors.grey),
            ),

            child: Column(
              spacing: 10.w,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(bundle.name, style: TextStyle(fontSize: 20.sp)),
                    Text(
                      '\$ ${NumberFormat.decimalPattern().format(bundle.price)}',
                      textDirection: .ltr,
                      style: TextStyle(fontSize: 20.sp, fontWeight: .bold),
                    ),
                  ],
                ),
                Row(
                  spacing: 5.w,
                  children: [
                    const Icon(Icons.post_add, color: Colors.blue),
                    Text(l10n.posts),
                    Text('${bundle.posts}', style: const TextStyle(fontWeight: .bold)),
                  ],
                ),
                Row(
                  spacing: 5.w,
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    Text(l10n.stars),
                    Text('${bundle.stars}', style: const TextStyle(fontWeight: .bold)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
