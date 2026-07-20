import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';


class BookingsItemsCard extends StatelessWidget {
  final VoidCallback onView;
  final VoidCallback onInvoice;
  final VoidCallback onTicket;
  final VoidCallback onMap;
  final dynamic image;
  final String title;
  final String status;
  final String instituteName;
  final String city;
  final String time;
  final String personName;
  final String checkIn;
  const BookingsItemsCard({
    super.key,required this.image, required this.title, required this.status, required this.instituteName, required this.city, required this.time, required this.personName, required this.checkIn, required this.onView, required this.onInvoice, required this.onTicket, required this.onMap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal:  20),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                  color: Color(0xff000000).withValues(alpha: 0.05),
                  offset: Offset(0, 0),
                  blurRadius: 20,
                  spreadRadius: 0
              )
            ]
        ),
        child: Padding(padding: EdgeInsets.all(16), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: CustomNetworkImage(
                imageUrl:  image,
                height: 167.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(
                  title,
                  style: AppTextStyle.semiBoldBlack12().copyWith(
                    color: Colors.black,
                    fontSize: 16.sp,
                  ),
                ),),
                SizedBox(width:  12.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(width: 1, color: Color(0xff15D776),)
                  ),
                  child: Center(
                    child: Text(
                      status.tr,
                      style: AppTextStyle.semiBoldBlack12().copyWith(
                        color:  Color(0xff15D776),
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
                  instituteName,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color:  Color(0xff666666),
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox( width: 6.w,),
                Container(
                  height: 4.h,
                  width: 4.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Color(0xff666666)
                  ),
                ),
                SizedBox(width: 6.w,),
                Text(
                  city,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color:  Color(0xff666666),
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h,),
            Row(
              children: [
                SvgPicture.asset(AppImages.blackClock, height: 20.h, width: 20.w,),
                SizedBox(width: 4.w,),
                Text(
                  time,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color:  Color(0xff666666),
                    fontSize: 13.sp,
                  ),
                ),
                Spacer(),
                SvgPicture.asset(AppImages.blackPerson, height: 20.h, width: 20.w,),
                SizedBox(width: 4.w,),
                Text(
                  personName,
                  style: AppTextStyle.mediumBlack12().copyWith(
                    color:  Color(0xff666666),
                    fontSize: 13.sp,
                  ),
                ),

              ],
            ),
            SizedBox(height: 8.h,),
            Text(
              "Check-In : $checkIn",
              style: AppTextStyle.mediumBlack12().copyWith(
                color:  Color(0xff666666),
                fontSize: 13.sp,
              ),
            ),
            SizedBox(height: 20.h,),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onView,
                    child: Container(
                      height: 30.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(width: 1, color: Color(0xff6B7280)),
                          color: Colors.transparent
                      ),
                      child: Center(
                        child: Text(
                          "View".tr,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Color(0xff6B7280),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w,),
                Expanded(
                  child: GestureDetector(
                    onTap: onInvoice,
                    child: Container(
                      height: 30.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(width: 1, color: Color(0xff6B7280)),
                          color: Colors.transparent
                      ),
                      child: Center(
                        child: Text(
                          "Invoice".tr,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Color(0xff6B7280),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h,),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onTicket,
                    child: Container(
                      height: 30.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(width: 1, color: Color(0xff6B7280)),
                          color: Colors.transparent
                      ),
                      child: Center(
                        child: Text(
                          "Tickets".tr,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Color(0xff6B7280),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w,),
                Expanded(
                  child: GestureDetector(
                    onTap: onMap,
                    child: Container(
                      height: 30.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(width: 1, color: Color(0xff6B7280)),
                          color: Colors.transparent
                      ),
                      child: Center(
                        child: Text(
                          "Map".tr,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Color(0xff6B7280),
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),),
      ),
    );
  }
}

