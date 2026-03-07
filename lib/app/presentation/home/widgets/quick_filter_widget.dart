import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuickFilterWidget extends StatelessWidget {
  const QuickFilterWidget({super.key, required this.onPressed, required this.title, required this.icon});

  final String title;
  final Widget icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(10.r),
      elevation: 1,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          padding: EdgeInsets.all(8.w),
          height: .20.sw,
          decoration: BoxDecoration(
            border: Border.all(width: 1.5.w, color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: .center,
            spacing: 5.w,
            children: [
              icon,
              Text(title, style: TextStyle(fontSize: 12.sp)),
            ],
          ),
        ),
      ),
    );
  }
}
