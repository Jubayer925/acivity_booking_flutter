import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../util/text_style/app_text_style.dart';

class GiftButton extends StatelessWidget {
  final dynamic h;
  final Icon? defaultIcon;
  final String title;
  final VoidCallback onTap;
  final dynamic icon;
  const GiftButton({super.key, required this.title, required this.onTap, this.icon,  this.defaultIcon, this.h});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: h?? 34.h.h,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFF4912E),
              Color(0xFFEC387D),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFF4912E),
                        Color(0xFFEC387D),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(32),
                  ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: AppTextStyle.semiBoldBlack12().copyWith(
                          color: Colors.white,
                          fontSize: 10.sp,
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      defaultIcon?? SvgPicture.asset( icon, height: 10.h, width: 10.w),
                    ],
                  ),

                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
