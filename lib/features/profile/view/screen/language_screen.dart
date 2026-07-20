import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/profile/controller/language_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../home/controller/home_controller.dart';

class LanguageScreen extends StatelessWidget {
  static const String routeName = '/language_screen';
   LanguageScreen({super.key});

  final LanguageController controller = Get.put(LanguageController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Language"),
          Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
            children: [
              SizedBox(height: 64.h,),
              Text("Select your preferred language to continue",
                style: AppTextStyle.mediumBlack12(
                ).copyWith(
                  color: Color(0xff514E4C),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 12.h,),
              Obx(() => GestureDetector(
                onTap: () async{
                  controller.toggleLang("English");
                  Get.snackbar("Success", "Language Changed");
                  final HomeController homeController = Get.find<HomeController>();
                  homeController.getAllHomeData(homeController.cityId.value.toString(),homeController.userId.value.toString());
                  await Future.delayed(Duration(seconds: 2));
                  Get.toNamed(UserBottomNavScreen.routeName);
                },
                child: Container(
                  height: 56.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(width: 1, color: Color(0xffeaeaea))
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("English (US)",
                          style: AppTextStyle.semiBoldBlack12(
                          ).copyWith(
                            color: Color(0xff25221F),
                            fontSize: 16.sp,
                          ),
                        ),
                        SvgPicture.asset(controller.selectedLang.value == "English" ? AppImages.selectFill : AppImages.selectBlank, height: 20.h, width: 20.w,)
                      ],
                    ),
                  ),
                ),
              )),
              SizedBox(height: 12.h,),
              Obx(() => GestureDetector(
                onTap: () async {
                  controller.toggleLang("Arabic");
                  Get.snackbar("Success", "Language Changed");
                  final HomeController homeController = Get.find<HomeController>();
                  homeController.getAllHomeData(homeController.cityId.value.toString(),homeController.userId.value.toString());
                  await Future.delayed(Duration(seconds: 2));
                  Get.toNamed(UserBottomNavScreen.routeName);
                },
                child: Container(
                  height: 56.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(width: 1, color: Color(0xffeaeaea))
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("العربية",
                          style: AppTextStyle.semiBoldBlack12(
                          ).copyWith(
                            color: Color(0xff25221F),
                            fontSize: 16.sp,
                          ),
                        ),
                        SvgPicture.asset(controller.selectedLang.value == "English" ? AppImages.selectBlank : AppImages.selectFill, height: 20.h, width: 20.w,)
                      ],
                    ),
                  ),
                ),
              ))
            ],
          ),)
        ],
      )),
    );
  }
}
