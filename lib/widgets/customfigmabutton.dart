import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomFigmaButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? leftIcon;
  final Widget? rightIcon;

  const CustomFigmaButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 320.w,
        height: 40.h,
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 12.w,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF002A4B),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// LEFT ICON
            if (leftIcon != null) ...[
              SizedBox(width: 16.w, height: 16.h, child: leftIcon),
              SizedBox(width: 8.w),
            ],

            /// TEXT
            Text(
              text,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                height: 1.4,
                color: Colors.white,
              ),
            ),

            /// RIGHT ICON
            if (rightIcon != null) ...[
              SizedBox(width: 8.w),
              SizedBox(width: 16.w, height: 16.h, child: rightIcon),
            ],
          ],
        ),
      ),
    );
  }
}
