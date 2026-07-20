import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../util/text_style/app_text_style.dart';


class CustomAppBar extends StatelessWidget {
  final VoidCallback? customOnBack;
  final Widget? rightWidget;
  final bool? isBack;
  final String title;
  const CustomAppBar({
    super.key, required this.title,
    this.isBack = true, this.rightWidget, this.customOnBack
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              isBack == true? GestureDetector(
                  onTap: customOnBack?? (){
                    Get.back();
                  },
                  child: SvgPicture.asset(AppImages.arrowBack, height: 24.h, width: 24.w,)) : SizedBox(height: 24.h, width: 24.w,),
              Text(
                title.tr,
                style: AppTextStyle.regularBlack12().copyWith(
                  color: Color(0xff071431),
                  fontSize: 20.sp,
                ),
              ),
              rightWidget?? SizedBox(height: 24.h, width: 24.w,)
            ],
          ),
        )
      ],
    );
  }
}
