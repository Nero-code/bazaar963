import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/router/router.dart';
import 'package:bazaar963/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PublishRequestWidget extends StatelessWidget {
  const PublishRequestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push(AppRoutes.editMyAds(id: '5')),
        child: Container(
          height: 120,
          margin: EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            border: .all(width: .5, color: Colors.grey),
            borderRadius: .circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    Text('اسم المركبة'),
                    Expanded(
                      child: Container(
                        width: MediaQuery.sizeOf(context).width,
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.all(8),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: Colors.grey.shade200),
                        child: Text('سيتم عرض رسائل التنبيه هنا...', textAlign: TextAlign.center),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Stack(
                  children: [
                    Image(image: AssetImage(AppImages.logo)),
                    Positioned.directional(
                      textDirection: Directionality.of(context),
                      end: 0,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Colors.grey.shade200),
                        child: Text(
                          rtl ? PubStatus.pending.ar : PubStatus.pending.en,
                          style: TextStyle(fontSize: 10, fontWeight: .bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
