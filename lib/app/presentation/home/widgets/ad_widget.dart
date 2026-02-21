import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/core/views/dialogs/login_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
        borderRadius: .circular(10),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: .circular(10),
            border: .all(width: .5, color: AppColors.bluePrimary),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network('${ApiRoutes.domain}/${ad.thumbnail}'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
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
                            children: [
                              Text((rtl ? ad.city.arabicName : ad.city.englishName) ?? ''),
                              const Icon(Icons.location_on, size: 15),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            spacing: 5,
                            children: [
                              Text('${ad.views}', style: const TextStyle(fontSize: 10)),
                              const Icon(Icons.visibility, size: 10),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: 35,
                        height: 35,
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
                        ),
                      ),
                      SizedBox(
                        width: 35,
                        height: 35,
                        child: IconButton(onPressed: () {}, icon: const Icon(Icons.share), padding: .zero),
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
