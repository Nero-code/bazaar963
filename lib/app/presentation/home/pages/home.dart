import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/router/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final spacing = 10.0;
  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          title: Row(
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
              Expanded(
                child: Material(
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.search),
                    borderRadius: .circular(5),
                    child: Container(
                      padding: .all(5),
                      decoration: BoxDecoration(border: .all(width: .5), borderRadius: .circular(5)),
                      child: Row(spacing: spacing, children: [Icon(Icons.search), Text('Search')]),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            width: screen.width,
            height: 100,
            child: ListView(
              scrollDirection: .horizontal,
              physics: PageScrollPhysics(),
              children: [
                SizedBox(
                  width: screen.width,
                  child: Container(
                    margin: .all(5),
                    decoration: BoxDecoration(border: .all(width: .5), borderRadius: .circular(10)),
                    child: Center(child: Icon(Icons.eighteen_mp)),
                  ),
                ),
              ].expand((e) => [e, e, e]).toList(),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Row(
            mainAxisSize: .max,
            mainAxisAlignment: .spaceEvenly,
            children: [
              InkWell(
                onTap: () {}, // Navigate to search screen and apply [Motors] filter.
                borderRadius: BorderRadius.circular(5),
                child: Ink(
                  padding: .all(8),
                  width: screen.width * .3,
                  decoration: BoxDecoration(
                    border: .all(width: 0.5, color: Colors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    mainAxisSize: .min,
                    spacing: 5,
                    children: [Icon(Icons.motorcycle), Text(rtl ? Category.motorcycles.ar : Category.motorcycles.en)],
                  ),
                ),
              ),
              InkWell(
                onTap: () {}, // Navigate to search screen and apply [Motors] filter.
                borderRadius: BorderRadius.circular(5),
                child: Ink(
                  padding: .all(8),
                  width: screen.width * .3,
                  decoration: BoxDecoration(
                    border: .all(width: 0.5, color: Colors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    mainAxisSize: .min,
                    spacing: 5,
                    children: [Icon(Icons.fire_truck), Text(rtl ? Category.trucks.ar : Category.trucks.en)],
                  ),
                ),
              ),
              InkWell(
                onTap: () {}, // Navigate to search screen and apply [Motors] filter.
                borderRadius: BorderRadius.circular(5),
                child: Ink(
                  padding: .all(8),
                  width: screen.width * .3,
                  decoration: BoxDecoration(
                    border: .all(width: 0.5, color: Colors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    mainAxisSize: .min,
                    spacing: 5,
                    children: [Icon(Icons.directions_car), Text(rtl ? Category.passenger.ar : Category.passenger.en)],
                  ),
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: spacing)),
        SliverPadding(
          padding: .all(spacing),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 43 / 50, // 81.99%
              mainAxisSpacing: spacing,
              crossAxisSpacing: spacing,
            ),
            itemBuilder: (context, index) => AdWidget(onTap: () => context.push(AppRoutes.adDetailsPath('0'))),
          ),
        ),
      ],
    );
  }
}
