import 'package:dotted_line/dotted_line.dart';
import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/recipent/controller/redeem_gift_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../checkout/view/screen/checkout_screen.dart';
import 'package:get/get.dart';

class RedeemGift2Screen extends StatelessWidget {
  static const String routeName = '/redeem_gift2_screen';
   RedeemGift2Screen({super.key});

  final RedeemGiftController controller = Get.find<RedeemGiftController>();


  @override
  Widget build(BuildContext context) {

    final apiResponse = controller.redeemModel;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Redeem Your Gift"),
          SizedBox(height: 24.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(width: 1, color: Color(0xffDBDBDB))
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ClipOval(child: CustomNetworkImage(imageUrl:  "${AppConstants.imageBase}${apiResponse?.activity?.serviceProviderIcon?.toString() ?? ""}", height: 36.h, width: 36.w, fit: BoxFit.cover,)),
                        SizedBox(width: 8.w,),
                        Expanded(
                          child: Text(
                            apiResponse?.activity?.productProvider?.toString() ?? "",
                            style: AppTextStyle.regularBlack12().copyWith(
                              color:  Color(0xff6B7280),
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w,),
                        Container(
                          decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(16)
                          ),
                          child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 4), child: Text(
                            "Monthly",
                            style: AppTextStyle.mediumBlack12().copyWith(
                              color:  Colors.white,
                              fontSize: 12.sp,
                            ),
                          ),),
                        )
                      ],
                    ),
                    SizedBox(height: 8.h,),
                    DottedLine(
                      dashLength: 4,
                      dashGapLength: 4,
                      lineThickness: 0.8,
                      dashColor: Color(0xffD1D5DB),
                    ),
                    SizedBox(height: 8.h,),
                    KeyValueText(k: "Activity", value: apiResponse?.activity?.name?.toString() ?? "",),
                    SizedBox(height: 8.h,),
                    KeyValueText(k: "City", value: apiResponse?.activity?.city?.toString() ?? "",),
                    SizedBox(height: 8.h,),
                    KeyValueText(k: "Location", value: apiResponse?.activity?.serviceLocation?.toString() ?? "",),
                    SizedBox(height: 8.h,),
                    KeyValueText(k: "Group Age", value: apiResponse?.activity?.age?.toString() ?? "",),
                    // SizedBox(height: 8.h,),
                    // KeyValueText(k: "Start Date", value: "23, Nov",),
                    // SizedBox(height: 8.h,),
                    // KeyValueText(k: "End Date", value: "18, Dec",),
                    SizedBox(height: 8.h,),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Week Days",
                              style: AppTextStyle.regularBlack12().copyWith(
                                color:  Color(0xff404A60),
                                fontSize: 14.sp,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: Color(0xffFFCE21),
                                  borderRadius: BorderRadius.circular(99)
                              ),
                              child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 4), child: Text(
                                "Sun",
                                style: AppTextStyle.mediumBlack12().copyWith(
                                  color:  Colors.black,
                                  fontSize: 16.sp,
                                ),
                              ),),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h,),
                        DottedLine(
                          dashLength: 4,
                          dashGapLength: 4,
                          lineThickness: 0.8,
                          dashColor: Color(0xffD1D5DB),
                        ),
                        SizedBox(height: 8.h,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Date Slots",
                              style: AppTextStyle.regularBlack12().copyWith(
                                color:  Color(0xff404A60),
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 10.w,),
                            Expanded(child: Text(
                               controller.selectedDateRange.value,
                              textAlign: TextAlign.end,
                              style: AppTextStyle.mediumBlack12().copyWith(
                                color:  Color(0xff071431),
                                fontSize: 16.sp,
                              ),
                            ),)
                          ],
                        ),
                        SizedBox(height: 8.h,),
                        DottedLine(
                          dashLength: 4,
                          dashGapLength: 4,
                          lineThickness: 0.8,
                          dashColor: Color(0xffD1D5DB),
                        ),
                        SizedBox(height: 8.h,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Time Slots",
                              style: AppTextStyle.regularBlack12().copyWith(
                                color:  Color(0xff404A60),
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 10.w,),
                            Expanded(child: Text(
                              controller.selectedTimeRange.value,
                              textAlign: TextAlign.end,
                              style: AppTextStyle.mediumBlack12().copyWith(
                                color:  Color(0xff071431),
                                fontSize: 16.sp,
                              ),
                            ),)
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomElevatedButton(text: "Redeem Gift", onPressed: () async {

              controller.redeemApiInfo(token: controller.redeemModel?.token ?? "", scheduleId: controller.selectedScheduleId.toString(), timeSlotId: controller.selectedTimeSlotId.toString());

              // showDialog(
              //   context: context,
              //   builder: (context) {
              //     return GiftBookedDialogue(
              //     );
              //   },
              // );

            }, radius: 16.0,),
          ),
          SizedBox(height: 20.h,)
        ],
      )),
    );
  }
}
