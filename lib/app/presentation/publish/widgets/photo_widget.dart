import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoWidget extends StatelessWidget {
  const PhotoWidget({
    super.key,
    required this.vehicleImage,
    required this.onRemoveImage,
    required this.l10n,
    required this.index,
  });

  final void Function(int i) onRemoveImage;

  final PublishImage vehicleImage;
  final AppLocalizations l10n;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.w,
      height: 120.w,
      child: Padding(
        padding: EdgeInsets.all(8.0.w),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                border: index == 0
                    ? .all(width: 2.w, color: AppColors.orangeSecondary)
                    : .all(width: .5.w, color: Colors.grey),
                borderRadius: BorderRadius.circular(8.r),
                // image: DecorationImage(image: NetworkImage('${ApiRoutes.domain}/${vehicleImage.url}'),
                //   fit: BoxFit.cover,),
              ),
              child: Image.network('${ApiRoutes.domain}/${vehicleImage.url}', cacheHeight: 100, fit: BoxFit.cover),
            ),
            SizedBox.square(
              dimension: 25.w,
              child: IconButton(
                icon: const Icon(Icons.remove_circle, color: Colors.red),
                iconSize: 15.r,
                onPressed: () => onRemoveImage(index),
              ),
            ),
            if (index == 0)
              Positioned(
                bottom: 0,
                child: Container(
                  width: 100.w,
                  height: 20.w,
                  alignment: .center,
                  decoration: BoxDecoration(
                    color: AppColors.orangeSecondary,
                    borderRadius: .vertical(bottom: .circular(8.r)),
                  ),
                  child: Text(l10n.mainPhoto),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
