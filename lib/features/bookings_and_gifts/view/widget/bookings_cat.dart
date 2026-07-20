import 'package:fahader1/features/bookings_and_gifts/controller/bookings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';


class BookingsCat extends StatelessWidget {
  final String value;
  const BookingsCat({
    super.key,
    required this.controller, required this.value,
  });

  final BookingsController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: () {
        controller.toggleCat(value);
        controller.getBookingsData(value.toLowerCase());
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
            gradient:  LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                controller.selectedCat.value == value? Color(0xFFF4912E) : Colors.transparent,
                controller.selectedCat.value == value? Color(0xFFEC387D) : Colors.transparent,
              ],
            ),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(width: 1, color: controller.selectedCat.value == value? Colors.transparent : Color(0xff6B7280))
        ),
        child: Center(
          child: Text(
            value.tr,
            style: AppTextStyle.semiBoldBlack12().copyWith(
              color: controller.selectedCat.value == value? Colors.white : Color(0xff6B7280),
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    ));
  }
}