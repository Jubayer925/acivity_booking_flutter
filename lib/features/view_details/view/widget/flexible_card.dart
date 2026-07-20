import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';



class FlexibleCard extends StatelessWidget {
  const FlexibleCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppImages.flexIcon, height: 28.h, width: 28.w,),
          SizedBox(width: 12.w,),
          Text(
            "This activity has ".tr,
            style: AppTextStyle.regularBlack12().copyWith(
              color:  Color(0xff252C32),
              fontSize: 14.sp,
            ),
          ),
          Text(
            "Flexible Timing.".tr,
            style: AppTextStyle.boldBlack12().copyWith(
              color:  Color(0xff252C32),
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}

