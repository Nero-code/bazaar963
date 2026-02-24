import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/core/views/dialogs/login_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

class AdWidget extends StatelessWidget {
  const AdWidget({super.key, required this.ad, required this.isFav});

  final VehicleAd ad;
  final bool isFav;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == .rtl;
    final isLogged = context.watch<AccountCubit>().state.when(unauthenticated: () => false, logged: () => true);
    return Material(
      child: InkWell(
        onTap: () => context.push(AppRoutes.adDetailsPath(ad.slug)),
        borderRadius: .circular(10.r),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: .circular(10.r),
            border: .all(width: .5.w, color: AppColors.bluePrimary),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AspectRatio(
                aspectRatio: 7 / 5,
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
                  child: Image.network('${ApiRoutes.domain}/${ad.thumbnail}', fit: .cover),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Text(
                  ad.manModel.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: const TextStyle(fontWeight: .bold, color: AppColors.bluePrimary),
                ),
              ),

              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text('\$${ad.price}', style: const TextStyle(color: AppColors.orangePrimary)),
                          Row(
                            spacing: 5.w,
                            children: [
                              Text(
                                (rtl ? ad.city.arabicName : ad.city.englishName) ?? '',
                                style: TextStyle(fontSize: 12.sp),
                              ),
                              Icon(Icons.location_on, size: 15.sp, color: Colors.red),
                            ],
                          ),
                          SizedBox(height: 10.w),
                          Row(
                            spacing: 5.w,
                            children: [
                              Text('${ad.views}', style: TextStyle(fontSize: 10.sp)),
                              Icon(Icons.visibility, size: 10.sp),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox.square(
                        dimension: 35.w,
                        child: IconButton(
                          onPressed: () {
                            if (isLogged) {
                              context.read<AdsBloc>().add(AdsEvent.like(adId: ad.id.toString()));
                            } else {
                              showDialog(context: context, builder: (context) => const LoginAlertDialog());
                            }
                          },
                          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: AppColors.bluePrimary),
                          padding: .zero,
                          iconSize: 20.r,
                        ),
                      ),
                      SizedBox(
                        width: 35,
                        height: 35,
                        child: IconButton(
                          onPressed: () {
                            final adUrl = '${AppRoutes.domain}${AppRoutes.adDetailsPath(ad.slug)}';
                            SharePlus.instance.share(ShareParams(uri: Uri.parse(adUrl)));
                          },
                          icon: const Icon(Icons.share),
                          color: Colors.blue,
                          padding: .zero,
                          iconSize: 20.r,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
