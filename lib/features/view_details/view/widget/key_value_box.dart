import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';



class KeyValueBox extends StatelessWidget {
  final String specialNeeds;
  final String parental;
  final String instruction;
  const KeyValueBox({
    super.key, required this.specialNeeds, required this.parental, required this.instruction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(width: 1, color: Color(0xffDBDBDB))
      ),
      child: Padding(padding: EdgeInsetsGeometry.all(12), child: Column(
        children: [
          Row(
            mainAxisAlignment:  MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Accept Special Needs:".tr,
                style: AppTextStyle.semiBoldBlack12().copyWith(
                  color:  Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),

              Text(
                specialNeeds,
                style: AppTextStyle.regularBlack12().copyWith(
                  color:  Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
          Row(
            mainAxisAlignment:  MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Parental Involvement:".tr,
                style: AppTextStyle.semiBoldBlack12().copyWith(
                  color:  Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),

              Text(
                parental,
                style: AppTextStyle.regularBlack12().copyWith(
                  color:  Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:  MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Instructions :".tr,
                style: AppTextStyle.semiBoldBlack12().copyWith(
                  color:  Color(0xff252C32),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(width: 10.w,),

              Expanded(
                child: Text(
                  instruction,
                  textAlign: TextAlign.end,
                  style: AppTextStyle.regularBlack12().copyWith(
                    color:  Color(0xff252C32),
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
        ],
      ),),
    );
  }
}

