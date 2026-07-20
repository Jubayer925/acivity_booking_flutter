import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../util/text_style/app_text_style.dart';


class AuthAppBar extends StatelessWidget {
  final String title;
  const AuthAppBar({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 34.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
                child: SvgPicture.asset(AppImages.authBackIcon, height: 24.h, width: 24.w,)),
            SizedBox(width: 16.w,),
            Text(
              title.tr,
              style: AppTextStyle.mediumBlack12().copyWith(
                color: Color(0xff000080),
                fontSize: 24.sp,
              ),
            ),
          ],
        )
      ],
    );
  }
}