import 'package:fahader1/features/recipent/controller/redeem_gift_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';

class TimeDateSelect extends StatelessWidget {
  const TimeDateSelect({
    super.key,
    required this.controller,
  });

  final RedeemGiftController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(width: 1, color: const Color(0xffDBDBDB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// -------- SELECT SCHEDULE --------
            Text(
              "Select Schedule",
              style: AppTextStyle.regularBlack12().copyWith(
                color: const Color(0xff252C32),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 8.h),

            Container(
              height: 52.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(width: 1, color: const Color(0xff6B7280)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: controller.selectedDateRange.value.isEmpty
                      ? null
                      : controller.selectedDateRange.value,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: controller.dateList.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item, overflow: TextOverflow.ellipsis),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    controller.selectedDateRange.value = value;
                    controller.updateTimeSlots(value);
                  },
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// -------- TIME SLOT --------
            Text(
              "Time Slot",
              style: AppTextStyle.regularBlack12().copyWith(
                color: const Color(0xff252C32),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 8.h),

            Container(
              height: 52.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(width: 1, color: const Color(0xff6B7280)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: controller.selectedTimeRange.value.isEmpty
                      ? null
                      : controller.selectedTimeRange.value,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: controller.timeList.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item, overflow: TextOverflow.ellipsis),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    controller.selectTimeSlot(value);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
