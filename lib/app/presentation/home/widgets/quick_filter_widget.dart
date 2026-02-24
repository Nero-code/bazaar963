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
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(5.r),
        child: Container(
          padding: EdgeInsets.all(8.w),
          height: .25.sw,
          decoration: BoxDecoration(
            border: Border.all(width: .5.w, color: Colors.grey),
            borderRadius: BorderRadius.circular(5.r),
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
