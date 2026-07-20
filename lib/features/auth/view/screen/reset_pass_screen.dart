import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/features/auth/controller/sign_up_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/auth_app_bar.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';

class ResetPassScreen extends StatelessWidget {
  static const String routeName = '/reset_pass_screen';
   ResetPassScreen({super.key});

  final TextEditingController newController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final SignupController controller = Get.find<SignupController>();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthAppBar(title: "Create New Password"),
              SizedBox(height: 58.h,),
              Text(
                "Your new password must be different from previously used password".tr,
                style: AppTextStyle.style(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff404A60)
                ),
              ),
              SizedBox(height: 32.h,),
              Text(
                "New password".tr,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff071431)
                ),
              ),
              SizedBox(height: 8.h),
              CustomTextField(
                hintText: "123abc@jk".tr,
                controller: newController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your new password";
                  } else if (value.length < 8) {
                    return "Password must be at least 8 characters";
                  }
                  return null;
                },
                height: 52.h,
              ),
              Text(
                "Confirm Password".tr,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff071431)
                ),
              ),
              SizedBox(height: 8.h),
              CustomTextField(
                hintText: "123abc@jk".tr,
                controller: confirmController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your confirm password";
                  } else if (value != newController.text) {
                    return "Password Mismatch";
                  }
                  return null;
                },
                height: 52.h,
              ),
              Spacer(),
              CustomElevatedButton(text: "Save".tr, onPressed: () {

                if (_formKey.currentState!.validate()) {
                  controller.resetNewPassInfo(newPass: newController.text.toString());
                }

              }),
              SizedBox(height: 20.h,),
            ],
          ),
        ),
      )),
    );
  }
}
