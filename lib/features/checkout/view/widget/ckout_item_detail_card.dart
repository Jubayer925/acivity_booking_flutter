import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/features/checkout/view/widget/select_child_dialogue.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/check_out_controller.dart';
import '../screen/checkout_screen.dart';


class CkoutItemDetailCard extends StatelessWidget {
  final CheckOutController controller;
  const CkoutItemDetailCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {

    final apiData = controller.cartModel;
    final orderLines = apiData?.orderLines;

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: orderLines?.length ?? 0,
      itemBuilder: (context, index) {

        final data = orderLines?[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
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
                      ClipOval(child: CustomNetworkImage(imageUrl: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()??""}", height: 36.h, width: 36.w,)),
                      SizedBox(width: 6.w,),
                      Expanded(
                        child: Text(
                          data?.productProvider ?? "",
                          style: AppTextStyle.regularBlack12().copyWith(
                            color:  Color(0xff6B7280),
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 6.w,),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(16)
                        ),
                        child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 4), child: Text(
                          data?.pricingType ?? "",
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Colors.white,
                            fontSize: 12.sp,
                          ),
                        ),),
                      ),
                      SizedBox(width: 6.w,),
                      GestureDetector(
                        onTap: () async {
                          controller.removeSingleCart(lineId: data?.lineId.toString() ??"", context: context);
                        },
                          child: SvgPicture.asset(AppImages.trash, height: 16.h,width: 16.w,)),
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
                  KeyValueText(k: "Activity".tr, value: data?.product ?? "",),
                  SizedBox(height: 8.h,),
                  KeyValueText(k: "City".tr, value: data?.city ?? "",),
                  SizedBox(height: 8.h,),
                  KeyValueText(k: "Location".tr, value: data?.location ?? "",),
                  DottedLine(
                    dashLength: 4,
                    dashGapLength: 4,
                    lineThickness: 0.8,
                    dashColor: Color(0xffD1D5DB),
                  ),
                  SizedBox(height: 8.h,),
                  KeyValueText(k: "Group Age".tr, value: data?.ageGroup ?? "",),
                  // SizedBox(height: 8.h,),
                  // KeyValueText(k: "Start Date", value: "23, Nov",),
                  // SizedBox(height: 8.h,),
                  // KeyValueText(k: "End Date", value: "18, Dec",),
                  SizedBox(height: 8.h,),
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Week Days".tr,
                              style: AppTextStyle.regularBlack12().copyWith(
                                color: Color(0xff404A60),
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 8.w,),

                            SizedBox(
                              height: 50,
                              //width: 220,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  (data?.weekdays ?? []).join(", "),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.end,
                                  style: AppTextStyle.mediumBlack12().copyWith(
                                    color: Colors.black,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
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
                            "Date Slots".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                              color:  Color(0xff404A60),
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 10.w,),
                          Expanded(child: Text(
                            data?.serviceScheduleId ?? "",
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
                            "Time Slots".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                              color:  Color(0xff404A60),
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 10.w,),
                          Expanded(child: Text(
                            data?.timeSlotId ?? "",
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
                      KeyValueText(k: "Unit Price".tr, value: data?.priceUnit.toString() ?? "",),
                    ],
                  ),
                  SizedBox(height: 16.h,),
                  Text(
                    "Tag Children".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                      color:  Color(0xff404A60),
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h,),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => SelectChildDialog(controller: controller, lineId: data?.lineId?.toString() ??"",),
                      );
                    },
                    child: Container(
                      height: 48.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(width: 1, color: const Color(0xff6B7280)),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            (data?.taggedChildIds != null && data!.taggedChildIds!.isNotEmpty)
                                ? ClipOval(child: CustomNetworkImage(imageUrl: "${AppConstants.imageBase}${data.taggedChildIds!.first.image ?? ""}", height: 20, width: 20,)) :
                                SizedBox(height: 20.h, width: 20.w,),
                            SizedBox(width: 10.w,),
                            Text(
                              (data?.taggedChildIds != null && data!.taggedChildIds!.isNotEmpty)
                                  ? data.taggedChildIds!.first.name ?? ""
                                  : "Select A Child?".tr,
                              style: AppTextStyle.regularBlack12().copyWith(
                                color: const Color(0xff6B7280),
                                fontSize: 12.sp,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Spacer(),
                            Icon(Icons.keyboard_arrow_down, size: 20,)
                          ],
                        ),
                      ),
                    ),
                  ),


                  SizedBox(height: 8.h,),
                  CustomTextField(
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffA6AAB5),
                    height: 48.h,
                    hintText: "Any Special Note..".tr,
                  )


                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
