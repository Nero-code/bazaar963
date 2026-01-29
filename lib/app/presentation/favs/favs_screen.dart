import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:flutter/material.dart';

class FavsScreen extends StatelessWidget {
  const FavsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favs')),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (context, index) {
          return AdWidget(onTap: () {});
        },
      ),
    );
  }
}
