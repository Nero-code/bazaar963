import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class MyPackageCard extends StatelessWidget {
  const MyPackageCard({super.key, required this.package});
  final Package package;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // final screen = MediaQuery.sizeOf(context);
    final style = TextStyle(fontSize: 10.sp);
    return Container(
      margin: .all(5.w),
      decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(10.r)),
      child: Row(
        mainAxisAlignment: .spaceBetween,

        children: [
          Container(
            padding: .all(7.w),
            decoration: BoxDecoration(color: Colors.blue.withAlpha(50), shape: .circle),
            child: Icon(Icons.wallet, color: Colors.blue, size: 25.r),
          ),
          Column(
            children: [
              Text(l10n.posts, style: style),
              Text('${package.posts}'),
            ],
          ),

          Column(
            children: [
              Text(l10n.stars, style: style),
              Text('${package.stars}'),
            ],
          ),

          Column(
            children: [
              Text(l10n.expirationDate, style: style),
              Text(
                DateFormat('dd/M/yyyy').format(package.expirationDate),
                style: TextStyle(color: package.hasExpired ? Colors.red : Colors.green),
              ),
            ],
          ),

          IconButton(
            onPressed: () => context.push(AppRoutes.packages),
            icon: const Icon(Icons.arrow_forward_ios_rounded),
            iconSize: 20.r,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}

// return Padding(
// padding: .all(8.w),
// child: Container(
// // height: screen.width * .25,
// width: 1.sw,
// padding: .all(8.w),
// decoration: BoxDecoration(
// borderRadius: .circular(10.r),
// color: Colors.transparent,
// border: .all(color: Colors.grey),
// ),
// child: Row(
// mainAxisAlignment: .spaceBetween,
// children: [
// Column(
// mainAxisAlignment: .spaceBetween,
// spacing: 10.w,
// children: [Text('${l10n.posts}: ${package.posts}'), Text('${l10n.stars}: ${package.stars}')],
// ),
// Column(
// mainAxisAlignment: .spaceBetween,
// mainAxisSize: .min,
// spacing: 10.w,
// children: [
// Text('${l10n.expirationDate}: ${DateFormat('d/M/y').format(package.expirationDate)}'),
// Material(
// color: Colors.transparent,
// child: InkWell(
// onTap: () {},
// child: Padding(
// padding: .symmetric(horizontal: 8.w),
// child: Text(l10n.buyMore, style: const TextStyle(color: Colors.blue)),
// ),
// ),
// ),
// ],
// ),
// ],
// ),
// ),
// );
