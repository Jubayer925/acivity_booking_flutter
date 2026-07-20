import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';




class MapAndContact extends StatelessWidget {
  final String mapLink;
  final String contactLink;
  const MapAndContact({
    super.key, required this.mapLink, required this.contactLink,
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
      child: Padding(padding: EdgeInsetsGeometry.all(12), child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final Uri url = Uri.parse(contactLink);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not open ')),
                  );
                }
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(width: .8, color: Color(0xffF4912E))
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Contact us".tr,
                          style: AppTextStyle.semiBoldBlack12().copyWith(
                            color:  Color(0xff252C32),
                            fontSize: 10.sp,
                          ),
                        ),
                        SizedBox(width: 8.w,),
                        SvgPicture.asset(AppImages.whatsApp, height: 16.h, width: 16.w,)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w,),
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final Uri url = Uri.parse(mapLink);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not open ')),
                  );
                }
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(width: .8, color: Color(0xffF4912E))
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "View On Map".tr,
                          style: AppTextStyle.semiBoldBlack12().copyWith(
                            color:  Color(0xff252C32),
                            fontSize: 10.sp,
                          ),
                        ),
                        SizedBox(width: 8.w,),
                        SvgPicture.asset(AppImages.map, height: 16.h, width: 16.w,)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),),
    );
  }
}

