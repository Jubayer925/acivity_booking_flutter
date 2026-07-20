import 'package:fahader1/common/widgets/custom_container.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';


class ActivityListViewCard extends StatelessWidget {
  final String title;
  final String status;
  final String venue;
  final String city;
  final String date;
  final String time;
  final String checkIn;
  const ActivityListViewCard({
    super.key,
    required this.title, required this.venue, required this.city, required this.date, required this.time, required this.checkIn, required this.status,
  });



  @override
  Widget build(BuildContext context) {
    return Custom20BlurContainer(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(
                title,
                style: AppTextStyle.semiBoldBlack12().copyWith(
                  color: Color(0xff000000),
                  fontSize: 16.sp,
                ),
              ),),
              SizedBox(width: 8.w,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 1, color: status == "Current"? Color(0xff15D776) : status == "Upcoming"? Color(0xffF4912E) : Color(0xff6B7280),)
                ),
                child: Center(
                  child: Text(
                    status.tr,
                    style: AppTextStyle.semiBoldBlack12().copyWith(
                      color: status == "Current"? Color(0xff15D776) : status == "Upcoming"? Color(0xffF4912E) : Color(0xff6B7280),
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 8.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                venue,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: Color(0xff666666),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(width: 8.w,),
              Container(
                height: 4,
                width: 4,
                decoration: BoxDecoration(
                    color: Color(0xff666666),
                    borderRadius: BorderRadius.circular(2)
                ),
              ),
              SizedBox(width: 8.w,),
              Text(
                city,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: Color(0xff666666),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(AppImages.calender, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                date,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: Color(0xff666666),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(width: 16.w,),
              SvgPicture.asset(AppImages.clock, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                time,
                style: AppTextStyle.mediumBlack12().copyWith(
                  color: Color(0xff666666),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
          Text(
            "Check-In : $checkIn",
            style: AppTextStyle.mediumBlack12().copyWith(
              color: Color(0xff666666),
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}