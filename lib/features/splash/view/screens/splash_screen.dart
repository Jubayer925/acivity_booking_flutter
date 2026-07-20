import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/app_lotties/app_loties.dart';
import '../../controller/splash_controller.dart';
import 'package:lottie/lottie.dart';


 class SplashScreen extends StatelessWidget {

  static const String routeName = '/splash_screen';
   const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashController = Get.find<SplashController>();
    splashController.startTimer();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centers vertically
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              Expanded(child: SizedBox()),
              Image.asset(AppImages.splashLogo, height: 86.h,width: 263.w,),

              SizedBox(height: 200.h,),
              Column(
                children: [
                  Lottie.asset(
                    AppLotties.loadingLottie,
                    height: 120.h,
                    width: 120.w,
                  ),
                  SizedBox(height: 32.h,),
                ],
              ),
              SizedBox(height: 35.h,),
            ],
          ),
        ),
      ),
    );
  }
}
