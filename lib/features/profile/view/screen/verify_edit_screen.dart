import 'package:fahader1/features/profile/controller/edit_information_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common/widgets/auth_app_bar.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:flutter/services.dart';

import 'change_password_screen.dart';

class VerifyEditScreen extends StatelessWidget {
  static const String routeName = '/verify-edit-screen';
   VerifyEditScreen({super.key});

  final EditInformationController controller = Get.find<EditInformationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [

            AuthAppBar(title: "Verify phone number".tr,),
            SizedBox(height: 97.h,),
            Text(
              "${"Code has been send to".tr} ${controller.selectedPhone.value}",
              style: AppTextStyle.regularBlack12().copyWith(
                color: Color(0xff636F85),
                fontSize: 18.sp,
              ),
            ),
            SizedBox(height: 60.h,),

            OtpTextField(
              contentPadding: const EdgeInsets.all(25),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              enabled: true,
              numberOfFields: 4,
              fieldWidth: 71.92.w,
              fieldHeight: 71.92.h,
              borderRadius: BorderRadius.circular(7.38.r),
              showFieldAsBox: true,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              filled: true,
              fillColor: Color(0xffEC3A7C).withValues(alpha: 0.1),
              borderWidth: 1.0.w,
              enabledBorderColor: const Color(0xffDFDFDF),
              borderColor: Colors.black,
              focusedBorderColor: Color(0xffEC397C),
              textStyle: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
              onCodeChanged: controller.updateOtp,
              onSubmit: controller.updateOtp,
            ),

            SizedBox(height: 60.h,),
            Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: controller.canResend.value
                            ? controller.resendCode
                            : null,
                        child: Text(
                          "Resend Code".tr,
                          style: AppTextStyle.style(
                            color: controller.canResend.value
                                ? AppColors.c25221F
                                : Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      if (!controller.canResend.value)
                        Text(
                          'In ${controller.start.value} second${controller.start.value != 1 ? 's' : ''}',
                          style: AppTextStyle.style(
                            color: AppColors.c25221F,
                            fontSize: 14,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: DuoButtonRow(
                onCancel: (){},
                onOk: (){},
                okText: "Verify",
              ),
            ),
            SizedBox(height: 20,)
          ],
        ),
      )),
    );
  }
}
