import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class BuyMoreAdsDialog extends StatelessWidget {
  const BuyMoreAdsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: Container(
        padding: EdgeInsets.all(15.w),
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.blue),
        child: Icon(Icons.message, size: 40.r, color: Colors.white),
      ),
      title: Text(l10n.buyMoreTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.buyMoreBody),

          SizedBox(
            width: 1.sw,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
              onPressed: () {
                launchUrl(Uri.parse(AppRoutes.telegram));
                Navigator.pop(context);
              },
              child: Text(l10n.ok),
            ),
          ),
        ],
      ),
    );
  }
}
