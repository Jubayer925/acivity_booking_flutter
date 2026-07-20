import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../../util/app_lotties/app_loties.dart';
import '../../../../util/text_style/app_text_style.dart';

class RegisterSuccessDialogue extends StatelessWidget {
  const RegisterSuccessDialogue({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40.r),
      ),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40.r),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppImages.registerSuccess, height: 180.h, width: 180.w,),
            SizedBox(height: 32.h,),
            Text(
              "Congratulations!".tr,
              style: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xffec3b7a)
              ),
            ),
            SizedBox(height: 16.h,),
            Text(
              "Your account is ready to use. You will be redirected to the Login page in a few seconds..".tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff636F85)
              ),
            ),
            SizedBox(height: 32.h,),
            Lottie.asset(
              AppLotties.loadingLottie,
              height: 120.h,
              width: 120.w,
            ),

          ],
        ),
      ),
    );
  }
}
