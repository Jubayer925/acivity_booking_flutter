import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';



class CategoryGridContainer extends StatelessWidget {
  final String title;
  final dynamic logo;
  final dynamic bgColor;
  final VoidCallback onTap;
  const CategoryGridContainer({
    super.key, required this.title,required this.logo, required this.onTap, this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor ?? Colors.transparent,
          border: Border.all(color: Color(0xffEFEFEF), width: 1),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(padding: EdgeInsets.only(
          left: 10,
          right: 10,
          top: 21,
        ), child: Column(
          children: [
            //SvgPicture.asset(logo, height: 40.h, width: 40.w,),
            CustomNetworkImage(imageUrl: logo, height: 40.h, width: 40.w, fit: BoxFit.contain,),
            SizedBox(height: 6.h,),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.mediumBlack12().copyWith(
                color:  Color(0xff000080),
                fontSize: 12.sp,
              ),
            ),

          ],
        ),),
      ),
    );
  }
}
