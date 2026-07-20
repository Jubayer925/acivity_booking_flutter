import 'package:fahader1/common/widgets/gradient_text.dart';
import 'package:fahader1/features/bookings_and_gifts/controller/bookings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';


class ToggleBookingsTab extends StatelessWidget {
  const ToggleBookingsTab({
    super.key,
    required this.controller,
  });

  final BookingsController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Container(
      height: 38.h,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xffeeeeee),
          borderRadius: BorderRadius.circular(38.r)
      ),
      child: Obx( () => Padding(padding: EdgeInsets.all(4), child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              child: controller.selectedTab.value == "bookings"? GestureDetector(
                onTap: () {
                  controller.toggleTab("bookings");
                },
                child: Container(
                  height: 30.h,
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
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Center(
                    child: Text(
                      "Bookings".tr,
                      style: AppTextStyle.semiBoldBlack12().copyWith(
                        color: Colors.white,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
              ) : GestureDetector(
                onTap: () {
                  controller.toggleTab("bookings");
                },
                child: Container(
                  height: 28.h,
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
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(1),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xffeeeeee),
                        borderRadius: BorderRadius.circular(28.r),
                      ),
                      child: Center(
                          child: CustomGradientText(text: "Bookings".tr, wight: FontWeight.w700, size: 12.sp,)
                      ),
                    ),
                  ),
                ),
              )
          ),
          SizedBox(width: 12.w,),
          Expanded(
              child: controller.selectedTab.value == "gifts"? GestureDetector(
                onTap: () {
                  controller.toggleTab("gifts");
                  controller.getGiftsData();
                },
                child: Container(
                  height: 30.h,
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
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Center(
                    child: Text(
                      "Gifts".tr,
                      style: AppTextStyle.semiBoldBlack12().copyWith(
                        color: Colors.white,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
              ) : GestureDetector(
                onTap: () {
                  controller.toggleTab("gifts");
                  controller.getGiftsData();
                },
                child: Container(
                  height: 28.h,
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
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(1),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xffeeeeee),
                        borderRadius: BorderRadius.circular(28.r),
                      ),
                      child: Center(
                          child: CustomGradientText(text: "Gifts".tr, wight: FontWeight.w700, size: 12.sp,)
                      ),
                    ),
                  ),
                ),
              )
          ),

        ],
      ),)),
    ),);
  }
}
