import 'package:bazaar963/app/presentation/home/widgets/publish_request_widget.dart';
import 'package:flutter/material.dart';

class MyAdsPage extends StatelessWidget {
  const MyAdsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 5,
        children: [
          SizedBox(height: MediaQuery.paddingOf(context).top),
          for (int i = 0; i < 10; i++) PublishRequestWidget(),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}
