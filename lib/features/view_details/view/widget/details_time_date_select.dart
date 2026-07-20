import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';

class DetailsTimeDateSelect extends StatelessWidget {
  const DetailsTimeDateSelect({
    super.key,
    required this.controller,
  });

  final DetailsController controller;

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
              "Select Schedule".tr,
              style: AppTextStyle.regularBlack12().copyWith(
                color: const Color(0xff252C32),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 8.h),

            GestureDetector(
              onTap: () {
                if(controller.dateList.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("This activity currently has no available schedules or seats")));
                }
              },
              child: Container(
                height: 52.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(width: 1, color: const Color(0xff6B7280)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    hint: Text(
                      "Select Date".tr, overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.regularBlack12().copyWith(
                        color: Color(0xff6B7280),
                        fontSize: 14.sp,
                      ),
                    ),
                    value: controller.dateList.contains(
                        controller.selectedDateRange.value)
                        ? controller.selectedDateRange.value
                        : null,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: controller.dateList.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(
                            item, overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.regularBlack12().copyWith(
                            color: Color(0xff6B7280),
                            fontSize: 14.sp,
                          ),
                        ),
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
            ),

            SizedBox(height: 12.h),

            /// -------- TIME SLOT --------
            Text(
              "Time Slot".tr,
              style: AppTextStyle.regularBlack12().copyWith(
                color: const Color(0xff252C32),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 8.h),

            GestureDetector(
              onTap: () {
                if(controller.timeList.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("This activity currently has no available schedules or seats")));
                }
              },
              child: Container(
                height: 52.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(width: 1, color: const Color(0xff6B7280)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    hint: Text(
                      "Select Time".tr, overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.regularBlack12().copyWith(
                        color: Color(0xff6B7280),
                        fontSize: 14.sp,
                      ),
                    ),
                    isExpanded: true,
                    value: controller.timeList.contains(
                        controller.selectedTimeRange.value)
                        ? controller.selectedTimeRange.value
                        : null,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: controller.timeList.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(
                          item, overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.regularBlack12().copyWith(
                            color: Color(0xff6B7280),
                            fontSize: 13.sp,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      controller.selectTimeSlot(value);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
