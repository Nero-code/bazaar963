import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:flutter/material.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.size = 25});

  final double? size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: size,
        child: const CircularProgressIndicator(strokeCap: .round, color: AppColors.bluePrimary),
      ),
    );
  }
}
