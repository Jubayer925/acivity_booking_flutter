import 'package:fahader1/common/widgets/custom_container.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/profile/controller/child_profile_controller.dart';
import 'package:fahader1/features/profile/view/screen/add_child_screen.dart';
import 'package:fahader1/features/profile/view/screen/my_children_screen.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';

import '../../controller/profile_controller.dart';
import '../screen/child_profile_screen.dart';


class MyChildrenCard extends StatelessWidget {
   MyChildrenCard({
    super.key,
  });

  final ProfileController controller = Get.find<ProfileController>();
  final ChildProfileController childProfileController = Get.find<ChildProfileController>();



  @override
  Widget build(BuildContext context) {
    return Custom12Blur4YContainer(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 0),
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () {
                Get.toNamed(MyChildrenScreen.routeName);
              },
              child: Container(
                color: Colors.transparent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "My Children".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                        color: Color(0xff252C32),
                        fontSize: 14.sp,
                      ),
                    ),

                    SvgPicture.asset(AppImages.rightArrow, height: 16.h, width: 16.w,)
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 180.h,
            child:  (controller.profileModel?.children?.length?? 0) == 0? Center(
              child: Text(
                "Currently No Child Added",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),
            ) :
            Center(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.profileModel?.children?.length?? 0,
                padding: EdgeInsets.only(left: 16),
                shrinkWrap: true,
                itemBuilder: (context, index) {

                  final data = controller.profileModel?.children?[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                        childProfileController.requiredIdForChildProfile.value = data?.id.toString()?? "";
                        childProfileController.getChildProfileData(data?.id.toString()?? "");
                        Get.toNamed(ChildProfileScreen.routeName);
                      },
                      child: Custom12Blur4YContainer(
                        width: 120.w,
                        margin: EdgeInsets.symmetric(vertical: 10),
                        padding: EdgeInsets.zero,
                        child: Padding(padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16
                        ), child: Column(
                          children: [
                            ClipOval(
                              child: CustomNetworkImage(
                                imageUrl:  "${AppConstants.imageBase}${data?.image?.toString()??""}",
                                height: 71.h,
                                width: 71.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 12.h,),
                            Expanded(child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                 data?.name?.toString()??"",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.mediumBlack12().copyWith(
                                    color: Color(0xff252C32),
                                    fontSize: 10.sp,
                                  ),
                                ),
                                Text(
                                  "${"Gender".tr}: ${data?.gender?.toString()??""}",
                                  style: AppTextStyle.regularBlack12().copyWith(
                                    color: Color(0xff252C32),
                                    fontSize: 8.sp,
                                  ),
                                ),
                                Text(
                                  "${"Age".tr}: ${data?.age?.toString()??""} ${"Years".tr}",
                                  style: AppTextStyle.regularBlack12().copyWith(
                                    color: Color(0xff252C32),
                                    fontSize: 8.sp,
                                  ),
                                ),
                              ],
                            ))
                          ],
                        ),),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16),
            child: AddChildButton(),
          ),


        ],
      ),
    );
  }
}

class AddChildButton extends StatelessWidget {
  const AddChildButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AddChildScreen.routeName);
      },
      child: Container(
        height: 40.h,
        width: double.infinity,
        decoration: BoxDecoration(
            gradient:  LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF4912E),
                Color(0xFFEC387D),
              ],
            ),
            borderRadius: BorderRadius.circular(40)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.whiteAdd, height: 16.h, width: 16.w,),
            SizedBox(width: 8.w,),
            Text(
              "Add Child".tr,
              style: AppTextStyle.semiBoldBlack12().copyWith(
                color: Colors.white,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

