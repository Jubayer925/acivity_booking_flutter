import 'package:fahader1/features/gift/controller/gift_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class GiftCounter extends StatelessWidget {
  const GiftCounter({
    super.key,
    required this.controller,
  });

  final GiftController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      height: 47.h,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(width: 1, color: Color(0xffDBDBDB))
      ),
      child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 10), child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          GestureDetector(onTap: () {
            if(controller.selectedItemCount.value > 1) {
              controller.selectedItemCount.value--;
            }
          }, child: SvgPicture.asset(AppImages.stepMinus, height: 20.h, width: 30.w,)),
          Text(
            controller.selectedItemCount.value.toString(),
            style: AppTextStyle.mediumBlack12().copyWith(
              color:  Color(0xff1F243E),
              fontSize: 16.sp,
            ),
          ),
          GestureDetector(onTap: () {
            controller.selectedItemCount.value++;
          }, child: SvgPicture.asset(AppImages.stepPlus, height: 20.h, width: 30.w,))

        ],
      ),),
    ));
  }
}

