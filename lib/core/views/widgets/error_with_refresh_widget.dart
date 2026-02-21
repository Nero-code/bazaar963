import 'package:flutter/material.dart';

class ErrorWithRefreshWidget extends StatelessWidget {
  const ErrorWithRefreshWidget({super.key, required this.massage, required this.onRefresh});
  final String massage;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(massage),
          IconButton(onPressed: onRefresh, icon: const Icon(Icons.refresh)),
        ],
      ),
    );
  }
}
