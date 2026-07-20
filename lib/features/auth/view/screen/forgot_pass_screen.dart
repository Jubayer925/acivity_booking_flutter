import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/auth_app_bar.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/features/auth/controller/sign_up_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../util/text_style/app_text_style.dart';

class ForgotPassScreen extends StatelessWidget {
  static const String routeName = '/forgot_pass_screen';
   ForgotPassScreen({super.key});
  final TextEditingController numberController = TextEditingController();

  final SignupController signupController = Get.find<SignupController>();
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
              AuthAppBar(title: "Forgot Password"),
              SizedBox(height: 58.h,),
              Text(
                "Please enter your phone number to receive a verification code".tr,
                style: AppTextStyle.style(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff404A60)
                ),
              ),
              SizedBox(height: 32.h,),
              Text(
                "Phone Number".tr,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121117)
                ),
              ),
              SizedBox(height: 8.h,),
              CustomTextField(
                hintText: "Enter phone number",
                controller: numberController,
                isNumber: true,
                showCountryCode: true,
                onChanged: signupController.setPhone,
                onCountryChanged: signupController.setCountry,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Enter phone number";
                  if (value.length < 8) return "Number must be at least 8 digits";
                  return null;
                },
              ),
              Spacer(),
              CustomElevatedButton(text: "Next".tr, onPressed: () {
                signupController.selectedPhone.value = "${signupController.countryCode}${numberController.text}";
                if (_formKey.currentState!.validate()) {
                  signupController.forgotPasswordInfo(mobile: "${signupController.countryCode}${numberController.text}");
                }

                if (kDebugMode) {
                  print("${signupController.countryCode}${numberController.text.toString()}");
                }

              }),
              SizedBox(height: 20.h,)
            ],
          ),
        ),
      )),
    );
  }
}
