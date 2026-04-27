import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PublishItemWidget extends StatelessWidget {
  const PublishItemWidget({super.key, required this.item, required this.onTap, required this.onBoost});

  final PublishItem item;
  final VoidCallback onTap;
  final VoidCallback onBoost;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final l10n = AppLocalizations.of(context)!;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              height: 120.w,
              margin: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border.all(width: .5.w, color: Colors.grey),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Text(item.ad.manModel.name),
                        Expanded(
                          child: Container(
                            width: MediaQuery.sizeOf(context).width,
                            padding: EdgeInsets.all(3.w),
                            margin: EdgeInsets.all(5.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5.r),
                              color: item.message?.isNotEmpty ?? false ? Colors.red : Colors.transparent,
                            ),
                            alignment: Alignment.center,
                            child: item.message == null || item.message!.isEmpty
                                ? ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.bluePrimary,
                                      foregroundColor: AppColors.white,
                                    ),
                                    onPressed: item.status == PubStatus.accepted && item.canBoost ? onBoost : null,
                                    label: Text(l10n.boost),
                                    icon: const Icon(Icons.rocket_launch),
                                  )
                                : Text(
                                    item.message ?? l10n.emptyStatus,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: AppColors.white, fontSize: 12.sp),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Stack(
                      alignment: AlignmentDirectional.topEnd,
                      children: [
                        ClipRRect(
                          borderRadius: .horizontal(end: Radius.circular(10.r)),
                          child: Image(image: NetworkImage('${ApiRoutes.domain}/${item.ad.thumbnail}')),
                        ),
                        Positioned.directional(
                          textDirection: Directionality.of(context),
                          end: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50.r),
                              color: mapStatusToColor(item.status),
                            ),
                            child: Text(
                              rtl ? item.status.ar : item.status.en,
                              style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color mapStatusToColor(PubStatus status) {
    switch (status) {
      case PubStatus.pending:
        return Colors.yellow.shade100;
      case PubStatus.rejected:
        return Colors.red.shade100;
      case PubStatus.accepted:
        return Colors.green.shade100;
      case PubStatus.closed:
        return Colors.grey.shade100;

      default:
        return Colors.grey.shade100;
    }
  }
}
