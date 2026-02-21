import 'dart:async';

import 'package:bazaar963/app/domain/entities/banner.dart';
import 'package:flutter/material.dart';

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
      if (currentIndex == 4) {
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
      height: 100,
      child: ListView(
        controller: _autoScrollController,
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        children: [
          SizedBox(
            width: screen.width,
            child: Container(
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(border: Border.all(width: .5), borderRadius: BorderRadius.circular(10)),
              child: const Center(child: Icon(Icons.eighteen_mp)),
            ),
          ),
        ].toList(),
      ),
    );
  }
}
