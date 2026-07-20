import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/profile/controller/add_child_controller.dart';
import 'package:fahader1/features/profile/view/widget/my_children_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/custom_container.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/child_profile_controller.dart';
import 'child_profile_screen.dart';

class MyChildrenScreen extends StatelessWidget {
  static const String routeName = '/my_children_screen';
   MyChildrenScreen({super.key});

  final AddChildController addChildController = Get.find<AddChildController>();
  final ChildProfileController childProfileController = Get.find<ChildProfileController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "My Children"),
          SizedBox(height: 20.h,),
          Expanded(child: Obx( () {
            return addChildController.isLoading.value == true ? FullScreenSkeleton() :

          SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              children: [
                SizedBox(height: 20.h,),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 1,
                  ),
                  itemCount: addChildController.allChildModel?.children?.length ?? 0,
                  itemBuilder: (context, index) {

                    final data = addChildController.allChildModel?.children?[index];

                    return GestureDetector(
                      onTap: () {
                        childProfileController.requiredIdForChildProfile.value = data?.id.toString()?? "";
                        childProfileController.getChildProfileData(data?.id.toString()?? "");
                        Get.toNamed(ChildProfileScreen.routeName);
                      },
                      child: Custom12Blur4YContainer(
                        width: 120.w,
                        padding: EdgeInsets.zero,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24.w,
                            vertical: 16.h,
                          ),
                          child: Column(
                            children: [
                              CustomNetworkImage(imageUrl: "${AppConstants.imageBase}${data?.image?.toString() ?? ""}", height: 71.h, width: 71.w, fit: BoxFit.cover,),
                              // Image.asset(
                              //   AppImages.demoProfile,
                              //   height: 71.h,
                              //   width: 71.w,
                              //   fit: BoxFit.cover,
                              // ),
                              SizedBox(height: 12.h),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      data?.name.toString() ?? "",
                                      style: AppTextStyle.mediumBlack12().copyWith(
                                        color: const Color(0xff252C32),
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                    Text(
                                      "${"Gender".tr}: ${data?.gender.toString()?? ""}",
                                      style: AppTextStyle.regularBlack12().copyWith(
                                        color: const Color(0xff252C32),
                                        fontSize: 8.sp,
                                      ),
                                    ),
                                    Text(
                                      "${"Age".tr}: ${data?.age.toString() ?? ""} ${"Years".tr}",
                                      style: AppTextStyle.regularBlack12().copyWith(
                                        color: const Color(0xff252C32),
                                        fontSize: 8.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h,)
              ],
            ),
            ),
          );})),

          SizedBox(height: 20.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AddChildButton(),
          ),
          SizedBox(height: 20.h,),
        ],
      )),
    );
  }
}
