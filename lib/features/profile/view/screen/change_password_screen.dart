import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/helper/sharepreference_class.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../controller/change_password_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = '/change_password_screen';
   ChangePasswordScreen({super.key});

  final ChangePasswordController controller = Get.find<ChangePasswordController>();
  final TextEditingController oldController = TextEditingController();
  final TextEditingController newController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void checkToken() async {
    final token =
    await SharedPreferencesClass.getValue(AppConstants.token);

    if (kDebugMode) {
      print("Token is ========= $token");
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomAppBar(title: "Change Password"),
            SizedBox(height: 40.h,),
            Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Old Password".tr,
                  style: AppTextStyle.regularBlack12().copyWith(
                    color: Color(0xff4F586D),
                    fontSize: 16.sp
                  ),
                ),
                SizedBox(height: 8.h,),
                Obx(() => CustomTextField(
                  leftIcon: SvgPicture.asset(
                    AppImages.fieldLock,
                    height: 20.h,
                    width: 20.w,
                  ),
                  hintText: "Enter old password".tr,
                  controller: oldController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    } else if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  isPassword: true,
                  height: 52.h,
                  obscureText: controller.isPasswordHidden.value,
                  toggleVisibility: controller.togglePasswordVisibility,
                )),
                SizedBox(height: 16.h,),
                Text(
                  "New Password".tr,
                  style: AppTextStyle.regularBlack12().copyWith(
                      color: Color(0xff4F586D),
                      fontSize: 16.sp
                  ),
                ),
                SizedBox(height: 8.h,),
                Obx(() => CustomTextField(
                  leftIcon: SvgPicture.asset(
                    AppImages.fieldLock,
                    height: 20.h,
                    width: 20.w,
                  ),
                  hintText: "Enter New password".tr,
                  controller: newController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    } else if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    }
                    return null;
                  },
                  isPassword: true,
                  height: 52.h,
                  obscureText: controller.isNewPasswordHidden.value,
                  toggleVisibility: controller.toggleNewPasswordVisibility,
                )),
                SizedBox(height: 16.h,),
                Text(
                  "Confirm Password".tr,
                  style: AppTextStyle.regularBlack12().copyWith(
                      color: Color(0xff4F586D),
                      fontSize: 16.sp
                  ),
                ),
                SizedBox(height: 8.h,),
                Obx(() => CustomTextField(
                  leftIcon: SvgPicture.asset(
                    AppImages.fieldLock,
                    height: 20.h,
                    width: 20.w,
                  ),
                  hintText: "Enter Confirm password".tr,
                  controller: confirmController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    } else if (newController.text != confirmController.text) {
                      return "Password mismatch";
                    }
                    return null;
                  },
                  isPassword: true,
                  height: 52.h,
                  obscureText: controller.isConfirmPasswordHidden.value,
                  toggleVisibility: controller.toggleConfirmPasswordVisibility,
                )),
                Spacer(),
                DuoButtonRow(
                  onCancel: (){},
                  onOk: () async {
                    if (_formKey.currentState!.validate()) {

                      final token =
                           SharedPreferencesClass.getValue(AppConstants.token);

                      if (kDebugMode) {
                        print("Token is ========= $token");
                      }
                      checkToken();


                     final success = await controller.changePassInfo(oldPassword: oldController.text, newPassword: newController.text, context: context,);

                     if(success) {
                       Get.snackbar("Success", "Please login Again");
                       Get.offAllNamed(LoginScreen.routeName);
                       print("Pass changes ======================");
                     }

                    }
                  },
                  okText: "Change Password",
                ),
                SizedBox(height: 30.h,),
              ],
            ),))
          ],
        ),
      )),
    );
  }
}

class DuoButtonRow extends StatelessWidget {
  final String okText;
  final VoidCallback onCancel;
  final VoidCallback onOk;
  const DuoButtonRow({
    super.key, required this.onCancel, required this.onOk, required this.okText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onCancel,
            child: Container(
              height: 52.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(width: 1, color: Color(0xff6B7280))
              ),
              child: Center(
                child: Text(
                  "Cancel".tr,
                  style: AppTextStyle.semiBoldBlack12().copyWith(
                      color: Color(0xff6B7280),
                      fontSize: 16.sp
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w,),
        Expanded(child: CustomElevatedButton(height: 52.h, radius: 15.0,padding: EdgeInsets.symmetric(horizontal: 10), text: okText.tr, onPressed: onOk))
      ],
    );
  }
}
