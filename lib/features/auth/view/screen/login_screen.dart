import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/features/auth/controller/login_controller.dart';
import 'package:fahader1/features/auth/view/screen/forgot_pass_screen.dart';
import 'package:fahader1/features/auth/view/screen/sign_up_screen.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../util/helper/sharepreference_class.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = '/login_screen';
  LoginScreen({super.key});

  final LoginController controller = Get.find<LoginController>();


  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(
                  height: 34.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Obx(() => GestureDetector(
                          onTap: () {
                            controller.selectedLang.value == "English"
                                ? controller.toggleLang("Arabic")
                                : controller.toggleLang("English");
                          },
                          child: Container(
                            height: 24.h,
                            width: 91.w,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFF4912E),
                                  Color(0xFFEC387D),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            padding: const EdgeInsets.all(1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.languageIcon,
                                      height: 12.h,
                                      width: 12.w,
                                    ),
                                    Text(
                                      controller.selectedLang.value,
                                      style: AppTextStyle.regularBlack12()
                                          .copyWith(color: Color(0xffF4912E)),
                                    ),
                                    SvgPicture.asset(
                                      AppImages.languageArrowDown,
                                      height: 12.h,
                                      width: 14.w,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ))
                  ],
                ),
                SizedBox(
                  height: 34.h,
                ),
                Image.asset(
                  AppImages.splashLogo,
                  height: 86.h,
                  width: 263.w,
                ),
                SizedBox(
                  height: 24.h,
                ),
                Text(
                  "Sign In Your Account".tr,
                  style: AppTextStyle.semiBoldBlack12()
                      .copyWith(color: Color(0xff352864), fontSize: 24.sp),
                ),
                SizedBox(
                  height: 24.h,
                ),
                CustomTextField(
                  leftIcon: SvgPicture.asset(
                    AppImages.fieldEmail,
                    height: 20.h,
                    width: 20.w,
                  ),
                  hintText: "Email".tr,
                  controller: controller.emailController,
                  height: 52.h,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter an email";
                    } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                        .hasMatch(value)) {
                      return "Please enter a valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 16.h,
                ),
                Obx(() => CustomTextField(
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldLock,
                        height: 20.h,
                        width: 20.w,
                      ),
                      hintText: "Password".tr,
                      controller: controller.passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password";
                        }
                        return null;
                      },
                      isPassword: true,
                      height: 52.h,
                      obscureText: controller.isPasswordHidden.value,
                      toggleVisibility: controller.togglePasswordVisibility,
                    )),
                SizedBox(
                  height: 20.h,
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.toggleCheckbox();
                      },
                      child: Obx(
                        () => Container(
                          width: 16.w,
                          height: 16.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xffFB6348),
                              width: 2.w,
                            ),
                            borderRadius: BorderRadius.circular(4.r),
                            color: controller.isChecked.value == true
                                ? Color(0xffFB6348)
                                : AppColors.whiteColor,
                          ),
                          child: controller.isChecked.value == true
                              ? Icon(Icons.check,
                                  size: 12.w, color: Colors.white)
                              : null,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 12.w,
                    ),
                    Text(
                      "Remember me".tr,
                      style: AppTextStyle.semiBoldBlack12().copyWith(
                        color: Color(0xff352864),
                        fontSize: 14.sp,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(ForgotPassScreen.routeName);
                      },
                      child: Text(
                        "Forgot password?".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xffFB6348),
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                Obx(() => CustomElevatedButton(
                    text: "Sign In".tr,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {

                          controller.signInInfo();

                      }
                    },
                    child: controller.isLoading.value
                        ? SizedBox(
                      height: 20.h,
                      width: 20.w,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ) : Text(
                      "Sign In",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.whiteColor,
                          ),
                    ),

                    )),
                SizedBox(
                  height: 34.h,
                ),
                Row(
                  children: [
                    Expanded(
                        child: Container(
                      height: 1.h,
                      width: double.infinity,
                      color: Color(0xffEDEEF4),
                    )),
                    SizedBox(
                      width: 16.w,
                    ),
                    GestureDetector(
                      onTap: () async {
                        await SharedPreferencesClass.setValue('user_type', 'guest');
                        String? userType = await SharedPreferencesClass.getValue('user_type');
                        if (kDebugMode) {
                          print("User type is =================== $userType");
                        }
                        Get.toNamed(UserBottomNavScreen.routeName);
                      },
                      child: Text(
                        "Continue as a guest?".tr,
                        style: AppTextStyle.semiBoldBlack12().copyWith(
                            color: Color(0xff636F85),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(
                      width: 16.w,
                    ),
                    Expanded(
                        child: Container(
                      height: 1.h,
                      width: double.infinity,
                      color: Color(0xffEDEEF4),
                    )),
                  ],
                ),
                SizedBox(
                  height: 34.h,
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(SignupScreen.routeName);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account?".tr,
                        style: AppTextStyle.semiBoldBlack12().copyWith(
                            color: Color(0xff636F85),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400),
                      ),
                      Text(
                        " ${"Sign Up".tr}",
                        style: AppTextStyle.semiBoldBlack12().copyWith(
                          color: Color(0xffEC3C79),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      )),
    );
  }
}
