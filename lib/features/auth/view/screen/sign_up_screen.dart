import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/features/auth/controller/sign_up_controller.dart';
import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../util/helper/sharepreference_class.dart';
import '../../../bottom_nav/view/screen/bottom_nav_screen.dart';

class SignupScreen extends StatelessWidget {
  static const String routeName = '/sign_up_screen';
  SignupScreen({super.key});

  final SignupController controller = Get.find<SignupController>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: SvgPicture.asset(
                            AppImages.authBackIcon,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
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
                      "Create Your Account".tr,
                      style: AppTextStyle.semiBoldBlack12()
                          .copyWith(color: Color(0xff352864), fontSize: 24.sp),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    CustomTextField(
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldPerson,
                        height: 20.h,
                        width: 20.w,
                      ),
                      hintText: "Name".tr,
                      controller: nameController,
                      height: 52.h,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your name";
                        } else if (value.length < 2) {
                          return "Name must be at least 2 characters";
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    CustomTextField(
                      hintText: "Enter phone number",
                      controller: numberController,
                      isNumber: true,
                      showCountryCode: true,
                      onChanged: controller.setPhone,
                      onCountryChanged: controller.setCountry,
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Enter phone number";
                        if (value.length < 8) return "Number must be at least 8 digits";
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    CustomTextField(
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldEmail,
                        height: 20.h,
                        width: 20.w,
                      ),
                      hintText: "Email".tr,
                      controller: emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter an email";
                        } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                            .hasMatch(value)) {
                          return "Please enter a valid email";
                        }
                        return null;
                      },
                      height: 52.h,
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
                      controller: passwordController,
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
                                  ? Icon(Icons.check, size: 12.w, color: Colors.white)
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
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Obx(() => CustomElevatedButton(text: "Sign Up".tr, onPressed: () {
                      if (_formKey.currentState!.validate()) {

                        controller.selectedPhone.value = "${controller.countryCode}${numberController.text}";
                        controller.signUpInfo(
                            email: emailController.text.toString(),
                            password: passwordController.text.toString(),
                            name: nameController.text.toString(),
                            mobile: "${controller.countryCode.value}${numberController.text}"

                        );

                        if (kDebugMode) {
                          print("${controller.countryCode}${numberController.text.toString()}");
                        }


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
                        "Sign Up",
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
                        Get.toNamed(LoginScreen.routeName);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account?".tr,
                            style: AppTextStyle.semiBoldBlack12().copyWith(
                                color: Color(0xff636F85),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400),
                          ),
                          Text(
                            " ${"Sign In".tr}",
                            style: AppTextStyle.semiBoldBlack12().copyWith(
                              color: Color(0xffEC3C79),
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h,),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
