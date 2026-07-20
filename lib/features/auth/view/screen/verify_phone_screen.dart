import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/features/auth/controller/sign_up_controller.dart';
import 'package:fahader1/features/auth/controller/verify_phone_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/auth_app_bar.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:flutter/services.dart';

class VerifyPhoneScreen extends StatelessWidget {
  static const String routeName = '/verify_phone_screen';
   VerifyPhoneScreen({super.key});

  final VerifyPhoneController controller = Get.find<VerifyPhoneController>();
  final SignupController signupController = Get.find<SignupController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AuthAppBar(title: "Verify phone number".tr,),
              SizedBox(height: 97.h,),
              Text(
                "${"Code has been send to".tr} ${signupController.selectedPhone.value}",
                style: AppTextStyle.regularBlack12().copyWith(
                  color: Color(0xff636F85),
                  fontSize: 18.sp,
                ),
              ),
              SizedBox(height: 60.h,),

              OtpTextField(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                enabled: true,
                numberOfFields: 6,
                fieldWidth: 40.92.w,
                fieldHeight: 60.92.h,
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
              SizedBox(height: 91.h,),
              CustomElevatedButton(text: "Verify".tr, onPressed: () {
                if(controller.otpCode.value != "") {
                  controller.signUpOtpVerifyInfo(mobile: signupController.selectedPhone.value.toString(), otp: controller.otpCode.toString(), context: context);
                }

              })
            ],
          ),
        ),
      )),
    );
  }
}

