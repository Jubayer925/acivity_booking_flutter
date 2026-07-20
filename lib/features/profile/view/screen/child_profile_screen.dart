import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/profile/controller/child_profile_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/activity_list_card.dart';
import '../widget/child_appbar_right_widget.dart';

class ChildProfileScreen extends StatelessWidget {
  static const String routeName = '/child_profile_screen';
  ChildProfileScreen({super.key});

  final ChildProfileController controller = Get.find<ChildProfileController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(
            title: "Child Profile".tr,
            rightWidget: ChildProfileRightWidget(),
          ),
          Obx(() => Expanded(child: controller.isLoading.value == true ? FullScreenSkeleton() :

          SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 24.h,),
                ChildProfileInfoCard(
                  name: controller.childProfileModel?.name?.toString() ??"",
                  gender: controller.childProfileModel?.gender?.toString() ??"",
                  date: controller.childProfileModel?.dateOfBirth?.toString() ??"",
                  image: "${AppConstants.imageBase}${controller.childProfileModel?.image?.toString() ??""}",
                ),
                SizedBox(height: 32.h,),
                Text(
                  "Child Activities".tr,
                  style: AppTextStyle.semiBoldBlack12().copyWith(
                    color: Color(0xff000080),
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(height: 12.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ActivityCat(controller: controller,value: "All",),
                    SizedBox(width: 12.w,),
                    ActivityCat(controller: controller,value: "Current",),
                    SizedBox(width: 12.w,),
                    ActivityCat(controller: controller,value: "Upcoming",),
                    SizedBox(width: 12.w,),
                    ActivityCat(controller: controller,value: "Past",),
                    SizedBox(width: 12.w,),
                  ],
                ),
                SizedBox(height: 24.h,),

                // Filtered activities list wrapped in Obx
                Obx(() {
                  final filteredActivities = controller.filteredActivities;

                  if (filteredActivities.isEmpty) {
                    return _buildEmptyState();
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: filteredActivities.length,
                    itemBuilder: (context, index) {
                      final activity = filteredActivities[index];
                      final bookingType = activity.bookingType?.toLowerCase() ?? "";

                      // Determine status text based on booking_type
                      String status = "Past";
                      if (bookingType == "current") {
                        status = "Current";
                      } else if (bookingType == "upcoming") {
                        status = "Upcoming";
                      }

                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: ActivityListViewCard(
                          title: activity.name?.toString() ?? "",
                          venue: activity.serviceProvider?.toString() ?? "",
                          city: activity.city?.toString() ?? "",
                          date: "", // You might want to add date field to your Activity model
                          time: activity.timeSlot?.toString() ?? "",
                          checkIn: activity.checkIn?.toString() ?? "",
                          status: status,
                        ),
                      );
                    },
                  );
                })
              ],
            ),),
          )))

        ],
      )),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      children: [
        SizedBox(height: 50.h),
        Center(
          child: Text(
            "No ${controller.selectedActivityCat.value.toLowerCase()} activities found",
            style: AppTextStyle.regularBlack12().copyWith(
              color: Color(0xff6B7280),
              fontSize: 16.sp,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        if (controller.selectedActivityCat.value != "All")
          ElevatedButton(
            onPressed: () {
              controller.toggleActivity("All");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFF4912E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            ),
            child: Text(
              "View All Activities",
              style: AppTextStyle.mediumBlack12().copyWith(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
          ),
      ],
    );
  }
}

class ActivityCat extends StatelessWidget {
  final String value;
  const ActivityCat({
    super.key,
    required this.controller, required this.value,
  });

  final ChildProfileController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: () {
        controller.toggleActivity(value);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
            gradient:  LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                controller.selectedActivityCat.value == value? Color(0xFFF4912E) : Colors.transparent,
                controller.selectedActivityCat.value == value? Color(0xFFEC387D) : Colors.transparent,
              ],
            ),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(width: 1, color: controller.selectedActivityCat.value == value? Colors.transparent : Color(0xff6B7280))
        ),
        child: Center(
          child: Text(
            value.tr,
            style: AppTextStyle.semiBoldBlack12().copyWith(
              color: controller.selectedActivityCat.value == value? Colors.white : Color(0xff6B7280),
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    ));
  }
}

class ChildProfileInfoCard extends StatelessWidget {
  final dynamic image;
  final String name;
  final String gender;
  final String date;

  const ChildProfileInfoCard({
    super.key, this.image, required this.name, required this.gender, required this.date,
  });

  @override
  Widget build(BuildContext context) {
    print("========================= child screen image path $image");
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            ClipOval(child: CustomNetworkImage(imageUrl:  image, height: 80.h, width: 80.w, fit: BoxFit.cover,)),
            SizedBox(height: 12.h,),
            Text(
              name,
              style: AppTextStyle.mediumBlack12().copyWith(
                color: Color(0xff25221F),
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 12.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppImages.cake, height: 20.h, width: 20.w,),
                SizedBox(width: 8.w,),
                Text(
                  date,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color: Color(0xff252C32),
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(width: 18.w,),
                SvgPicture.asset(AppImages.genderIcon, height: 20.h, width: 20.w,),
                SizedBox(width: 8.w,),
                Text(
                  gender,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color: Color(0xff252C32),
                    fontSize: 12.sp,
                  ),
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}