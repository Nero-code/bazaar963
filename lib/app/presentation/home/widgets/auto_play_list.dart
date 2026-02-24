import 'dart:async';

import 'package:bazaar963/app/domain/entities/banner.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher_string.dart';

class AutoPlayList extends StatefulWidget {
  const AutoPlayList({super.key, required this.banners});

  final List<AdBanner> banners;

  @override
  State<AutoPlayList> createState() => _AutoPlayListState();
}

class _AutoPlayListState extends State<AutoPlayList> {
  final _autoScrollController = ScrollController(); // Controller for the horizontal banner
  Timer? timer;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return; // Check if the widget is still in the tree
      _autoScrollController.animateTo(
        MediaQuery.sizeOf(context).width * currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
      if (currentIndex == widget.banners.length - 1) {
        currentIndex = 0;
        return;
      }
      currentIndex++;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _autoScrollController.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return SizedBox(
      width: screen.width,
      height: .4.sw,
      child: ListView.builder(
        controller: _autoScrollController,
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        itemCount: widget.banners.length,
        itemBuilder: (c, i) {
          return Material(
            child: InkWell(
              onTap: widget.banners[i].link != null ? () => launchUrlString(widget.banners[i].link!) : null,
              child: SizedBox(
                width: 1.sw,
                child: Container(
                  margin: EdgeInsets.all(5.w),
                  decoration: BoxDecoration(
                    border: Border.all(width: .5.w),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Image.network('${ApiRoutes.domain}/${widget.banners[i].imageUrl}', fit: .fill),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
