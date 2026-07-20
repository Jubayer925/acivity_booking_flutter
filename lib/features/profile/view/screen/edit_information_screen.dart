import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/profile/controller/edit_information_controller.dart';
import 'package:fahader1/features/profile/controller/profile_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'change_password_screen.dart';

class EditInformationScreen extends StatelessWidget {
  static const routeName = '/EditInformationScreen';

  EditInformationScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  final EditInformationController controller = Get.find<EditInformationController>();
  final ProfileController profileController = Get.find<ProfileController>();
  final HomeController homeController = Get.find<HomeController>();

  void _showCityDropdown() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount:
          homeController.homeModel.value?.availableCities?.length ?? 0,
          itemBuilder: (context, index) {
            final city =
            homeController.homeModel.value?.availableCities?[index];

            return ListTile(
              title: Text(
                city?.name.toString() ?? "",
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              onTap: () async {
                await SharedPreferencesClass.setValue(
                    AppConstants.cityId, city?.id?.toString());
                await SharedPreferencesClass.setValue(
                    AppConstants.cityName, city?.name);
                homeController.selectedCity.value =
                    city?.name.toString() ?? "";
                homeController.cityId.value = city?.id.toString() ?? "";

                Get.back();
              },
            );
          },
        ),
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Initialize controllers with current values
    nameController.text = profileController.profileModel?.name ?? "";
    emailController.text = profileController.profileModel?.email ?? "";
    cityController.text = homeController.selectedCity.value.toString();
    phoneController.text = profileController.profileModel?.phone ?? "";

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          SizedBox(height: 26.h),
          CustomAppBar(title: "Information".tr),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h),
                    Text(
                      "Name".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xff4F586D), fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: nameController,
                      height: 48.h,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Email".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xff4F586D), fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: emailController,
                      height: 48.h,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Phone".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xff4F586D), fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: phoneController,
                      height: 48.h,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "City".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xff4F586D), fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    Obx(() {
                      cityController.text = homeController.selectedCity.value;

                      return CustomTextField(
                        controller: cityController,
                        onTap: _showCityDropdown,
                        read: true,
                        rightIcon: const Icon(Icons.keyboard_arrow_down),
                        height: 48.h,
                      );
                    }),
                    SizedBox(height: 16.h),
                    Text(
                      "Upload Profile Image".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                          color: Color(0xff4F586D), fontSize: 16.sp),
                    ),
                    SizedBox(height: 20.h),
                    Obx(() => SizedBox(
                      child: controller.selectedChildImage.value == null
                          ? DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          color: Color(0xffF4912E),
                          dashPattern: const [6, 6],
                          strokeWidth: 1.0,
                          radius: Radius.circular(12),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(12.r),
                              color: Colors.transparent,
                            ),
                            child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.upPhotoLogo,
                                      height: 48.h,
                                      width: 48.w,
                                    ),
                                    SizedBox(height: 20.h),
                                    Text(
                                      "Upload Photo".tr,
                                      style: AppTextStyle
                                          .regularBlack12()
                                          .copyWith(
                                          color:
                                          Color(0xff11181C),
                                          fontSize: 14.sp),
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      "PNG or JPG".tr,
                                      style: AppTextStyle
                                          .regularBlack12()
                                          .copyWith(
                                          color:
                                          Color(0xff64696B),
                                          fontSize: 12.sp),
                                    ),
                                    SizedBox(height: 20.h),
                                    CustomElevatedButton(
                                      padding: EdgeInsets.zero,
                                      text: "Upload".tr,
                                      textStyle: AppTextStyle
                                          .mediumBlack12()
                                          .copyWith(
                                          fontSize: 12.sp,
                                          color: Colors.white),
                                      onPressed: () {
                                        _showPicker(context,
                                            isFront: true);
                                      },
                                      height: 30.h,
                                      width: 90.w,
                                    )
                                  ],
                                )),
                          ),
                        ),
                      )
                          : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: GestureDetector(
                          onTap: () {
                            _showPicker(context, isFront: true);
                          },
                          child: Image.file(
                            File(controller
                                .selectedChildImage.value!.path),
                            width: double.infinity,
                            height: 200.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    )),
                    SizedBox(height: 30.h),
                    DuoButtonRow(
                      onCancel: () {
                        Get.back();
                      },
                      onOk: () async {
                        final currentContext = context;

                        if (kDebugMode) {
                          print("name: ${nameController.text}");
                          print("email: ${emailController.text}");
                          print("city: ${homeController.cityId}");
                          print(
                              "image: ${controller.selectedChildImage.value?.path}");
                        }

                        // Call the edit profile API
                        final success =
                        await profileController.editProfileInfo(
                          name: nameController.text.toString(),
                          email: emailController.text.toString(),
                          cityId: homeController.cityId.toString(),
                          image: controller.selectedChildImage.value,
                          phone: phoneController.text.toString(),
                          context: context,
                        );

                        if (success) {
                          // Show success snackbar
                          Get.snackbar(
                            'Success',
                            'Profile updated successfully',
                            snackPosition: SnackPosition.BOTTOM,
                            duration: Duration(seconds: 2),
                          );

                          // Refresh profile data
                          profileController.getProfile();
                          await Future.delayed(Duration(seconds: 1));

                          // Navigate back
                          if (currentContext.mounted) {
                            Navigator.pop(currentContext);
                          } else {
                            Get.back();
                          }
                        }
                        // Note: If OTP is required, the controller handles showing the message
                        // and returns false, so we don't close the screen here
                      },
                      okText: "Save",
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPicker(BuildContext context, {required bool isFront}) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}