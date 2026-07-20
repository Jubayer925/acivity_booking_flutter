import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';


class DetailsTitleLocationCard extends StatelessWidget {
  final String title;
  final BorderRadiusGeometry? customBorderRadius;
  final Widget? lastLineWidget;
  final Color? borderColor;
  final Color? bgColor;
  final String instituteName;
  final String houseName;
  final String location;
  final dynamic logo;
  const DetailsTitleLocationCard({
    super.key,
    required this.title,
    required this.instituteName,
    required this.houseName,
    required this.location,
    required this.logo, this.customBorderRadius, this.borderColor, this.bgColor, this.lastLineWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: bgColor?? Color(0xffF9F9F9),
          borderRadius: customBorderRadius?? BorderRadius.circular(8.r),
          border: Border.all(width: 1, color: borderColor?? Color(0xffB3BAC5))),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.boldBlack12()
                          .copyWith(color: Color(0xff252C32), fontSize: 16.sp),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Text(
                      instituteName,
                      style: AppTextStyle.regularBlack12()
                          .copyWith(color: Color(0xff6B7280), fontSize: 14.sp),
                    ),
                  ],
                )),
                SizedBox(
                  width: 8.w,
                ),
                ClipOval(
                  child: CustomNetworkImage(
                    imageUrl: logo,
                    height: 40.h,
                    width: 40.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              children: [
                SvgPicture.asset(
                  AppImages.blackBuilding,
                  height: 20.h,
                  width: 20.w,
                ),
                SizedBox(
                  width: 4.w,
                ),
                Text(
                  houseName,
                  style: AppTextStyle.regularBlack12()
                      .copyWith(color: Color(0xff4a4a4a), fontSize: 14.sp),
                ),
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              children: [
                SvgPicture.asset(
                  AppImages.grayLocation,
                  height: 20.h,
                  width: 20.w,
                ),
                SizedBox(
                  width: 4.w,
                ),
                Expanded(
                  child: Text(
                    location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.regularBlack12()
                        .copyWith(color: Color(0xff4a4a4a), fontSize: 14.sp),
                  ),
                ),
              ],
            ),
            lastLineWidget?? Container(),
          ],
        ),
      ),
    );
  }
}
