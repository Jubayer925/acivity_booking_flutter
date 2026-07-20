import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/app_colors/app_colors.dart';


class GiftBookedDialogue extends StatelessWidget {

  const GiftBookedDialogue({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
      contentPadding: EdgeInsets.all(24),
      content: SizedBox(
        height: 280.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppImages.paymentSuccess, height: 100.h, width: 150.w,),
                SizedBox(height: 32..h,),
                Text(
                    "Your Gift has been Booked",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.semiBoldBlack12().copyWith(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffEC3B7A)
                    )),
                SizedBox(height: 20.h),
                Text(
                    "We have sent your booking details to your mobile phone +966 55 555 5555",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regularBlack12().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff637381)
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
