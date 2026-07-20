import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';

class GuestAccessDialog extends StatelessWidget {
  const GuestAccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      contentPadding: EdgeInsets.all(20.w),
      content: SizedBox(
        height: 200.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// ----------- TEXT SECTION -----------
            Column(
              children: [
                Text(
                  "Unauthorized".tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.semiBoldBlack12().copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.c25221F,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Access denied. Please login to continue.".tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    fontSize: 18.sp,
                    color: const Color(0xff637381),
                  ),
                ),
              ],
            ),

            /// ----------- BUTTON SECTION -----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Cancel Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 52.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          width: .8,
                          color: const Color(0xffff6300),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Cancel".tr,
                          style: AppTextStyle.semiBoldBlack12().copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xffF4912E),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                /// Login Button
                Expanded(
                  child: Container(
                    height: 52.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffF4912E),
                          Color(0xffEC387D),
                        ],
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16.r),
                        onTap: () {
                          Get.toNamed(LoginScreen.routeName);
                        },
                        child: Center(
                          child: Text(
                            "Login".tr,
                            style: AppTextStyle.semiBoldBlack12().copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
