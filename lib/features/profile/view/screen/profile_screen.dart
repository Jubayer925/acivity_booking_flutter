import 'package:fahader1/common/widgets/custom_container.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/profile/view/widget/profile_bottom_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';
import '../../../bottom_nav/controller/bottom_nav_controller.dart';
import '../../controller/profile_controller.dart';
import '../widget/my_children_card.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile_screen';
   ProfileScreen({super.key});

  final ProfileController controller = Get.find<ProfileController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(
            title: "Profile",
            isBack: false,
          ),
          Expanded(
            child: Obx( () {

              return controller.isLoading.value == true ? FullScreenSkeleton() :

            SingleChildScrollView(
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
                children: [
                  SizedBox(height: 24.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              ClipOval(
                                child: CustomNetworkImage(
                                  imageUrl:  "${AppConstants.imageBase}${controller.profileModel?.image?.toString() ??""}",
                                  height: 80.h,
                                  width: 80.w,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h,),
                          Text(
                            controller.profileModel?.name?.toString() ??"",
                            style: AppTextStyle.mediumBlack12().copyWith(
                              color: Color(0xff25221F),
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      )

                    ],
                  ),
                  SizedBox(height: 24.h,),
                  MyChildrenCard(),
                  SizedBox(height: 24.h,),
                  GestureDetector(
                    onTap: () {
                      Get.find<UserBottomNavController>().setSelectedIndex(1);
                    },
                    child: Custom20BlurContainer(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppImages.cartFill, height: 20.h, width: 20.w,),
                          SizedBox(width: 12.w,),
                          Text(
                            "Your Orders".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                              foreground: Paint()..shader = AppColors.textLinearGradient,
                              fontSize: 14.sp,
                            ),
                          ),
                          Spacer(),
                          SvgPicture.asset(AppImages.colorRightArrow, height: 16.h, width: 16.w,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h,),
                  ProfileBottomCard(),
                  SizedBox(height: 24.h,)

                ],
              ),),
            );})
          )
        ],
      )),
    );
  }

  }