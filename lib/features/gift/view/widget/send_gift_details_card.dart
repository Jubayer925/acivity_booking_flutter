import 'package:dotted_line/dotted_line.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../checkout/view/screen/checkout_screen.dart';



class SendGiftLittleDetailsCard extends StatelessWidget {
  final dynamic logo;
  final String instituteName;
  final String type;
  final String title;
  final String city;
  final String location;
  final String age;
  final String gender;

  const SendGiftLittleDetailsCard({
    super.key, this.logo, required this.instituteName, required this.type, required this.title, required this.city, required this.location, required this.age, required this.gender,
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
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipOval(child: CustomNetworkImage(imageUrl:  logo, height: 36.h, width: 36.w, fit: BoxFit.cover,)),
                SizedBox(width: 8.w,),
                Expanded(
                  child: Text(
                    instituteName,
                    style: AppTextStyle.regularBlack12().copyWith(
                      color:  Color(0xff6B7280),
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                SizedBox(width: 10.w,),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16)
                  ),
                  child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 4), child: Text(
                    type,
                    style: AppTextStyle.mediumBlack12().copyWith(
                      color:  Colors.white,
                      fontSize: 12.sp,
                    ),
                  ),),
                )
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
            KeyValueText(k: "Activity".tr, value: title,),
            SizedBox(height: 8.h,),
            KeyValueText(k: "City".tr, value: city,),
            SizedBox(height: 8.h,),
            KeyValueText(k: "Location".tr, value: location,),
            SizedBox(height: 8.h,),
            KeyValueText(k: "Group Age".tr, value: age,),
            SizedBox(height: 8.h,),
            KeyValueText(k: "Gender".tr, value: gender,),
            SizedBox(height: 8.h,),
          ],
        ),
      ),
    );
  }
}
