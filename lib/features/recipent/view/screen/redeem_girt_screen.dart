import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/recipent/controller/redeem_gift_controller.dart';
import 'package:fahader1/features/recipent/view/screen/redeem_girft2_screen.dart';
import 'package:fahader1/features/recipent/view/widget/redeem_details_photo_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../view_details/view/widget/details_title_location_card.dart';
import '../widget/time_date_select_controller.dart';

class RedeemGirtScreen extends StatelessWidget {
  static const String routeName = '/redeem_gift_screen';
   RedeemGirtScreen({super.key});

  final RedeemGiftController controller = Get.find<RedeemGiftController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Redeem Your Gift"),
          Expanded(child: Obx( () {
            final apiData = controller.redeemModel?.activity;
           return controller.isLoading.value == true? FullScreenSkeleton() :
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: 20.h,),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(width: 1, color: Color(0xffEDEDED))
                    ),
                    child: Column(
                      children: [
                        RedeemDetailsPhotoCard(
                          onShareTap: () {},
                          time: "${apiData?.serviceHourDuration?.toString() ??""} hour",
                          calender: apiData?.pricingType?.toString() ??"",
                          classes: "",
                          genders: apiData?.childGender?.toString() ??"",
                          coach: "Coach",
                          age: apiData?.age?.toString() ??"",
                          rating: apiData?.ratingAvg?.toString() ??"",
                          totalStar: 0,
                          category: apiData?.tags?[0].toString() ??"",
                          bookings: "Bookings 189",
                          mainImage: "${AppConstants.imageBase}${apiData?.imageUrl?.toString()?? ""}",
                        ),
                        Column(
                          children: [
                            DetailsTitleLocationCard(
                              customBorderRadius: BorderRadius.only(bottomLeft: Radius.circular(8.r), bottomRight: Radius.circular(8.r)),
                              borderColor: Color(0xffededed),
                              bgColor: AppColors.whiteColor,
                              title: apiData?.name?.toString() ??"",
                              instituteName: apiData?.productProvider?.toString() ??"",
                              houseName: apiData?.city?.toString() ??"",
                              location: apiData?.serviceLocation?.toString() ??"",
                              logo: AppImages.logo,
                              lastLineWidget: Column(
                                children: [
                                  SizedBox(height: 4.h,),
                                  Text(
                                    "Gift From : Alex Rivera",
                                    style: AppTextStyle.regularBlack12()
                                        .copyWith(color: Color(0xff4a4a4a), fontSize: 14.sp),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  TimeDateSelect(controller: controller),
                  SizedBox(height: 30.h,),
                  CustomElevatedButton(text: "Next", onPressed: () {
                    if (kDebugMode) {
                      print(controller.selectedScheduleId.toString());
                      print(controller.selectedTimeSlotId.toString());
                    }

                    Get.toNamed(RedeemGift2Screen.routeName);
                  }, radius: 16.0,),
                  SizedBox(height: 20.h,),
                ],
              ),
            ),
          ) ;
          }
          )

          )
        ],
      )),
    );
  }
}
