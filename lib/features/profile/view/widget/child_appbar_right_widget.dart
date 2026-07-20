import 'package:fahader1/features/profile/view/screen/edit_child_screen.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';


class ChildProfileRightWidget extends StatelessWidget {
  const ChildProfileRightWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

        Get.toNamed(EditChildScreen.routeName);
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFF4912E),
              Color(0xFFEC387D),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(99),
        ),
        padding: EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  AppImages.editPen,
                  height: 12.h,
                  width: 12.w,
                ),
                SizedBox(width: 8.w,),
                Text(
                  "Edit",
                  style: AppTextStyle.regularBlack12()
                      .copyWith(color: Color(0xffF4912E)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}