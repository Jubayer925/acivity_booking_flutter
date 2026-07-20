import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';



class ExploreCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onExplore;
  const ExploreCard({
    super.key, required this.title, required this.description, required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFEB5675),
              Color(0xFF9652F0),
            ],
          ),
        ),
        child: Padding(padding: EdgeInsets.all(24), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.mediumBlack12().copyWith(
                color:  Colors.white,
                fontSize: 24.sp,
              ),
            ),
            SizedBox(height: 10.h,),
            Text(
              description,
              style: AppTextStyle.regularBlack12().copyWith(
                color:  Colors.white,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 10.h,),
            Material(
                color: Colors.transparent,
                child: CustomElevatedButton(
                  height: 36.h,
                  width: 120.w,
                  textStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500
                  ),
                  text: "Explore Now".tr, onPressed: onExplore, padding: EdgeInsets.symmetric(horizontal: 16,vertical: 0), context: context,))
          ],

        ),),
      ),
    );
  }
}