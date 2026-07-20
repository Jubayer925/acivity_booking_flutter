import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../common/widgets/gradient_text.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../checkout/view/screen/checkout_screen.dart';
import '../../controller/gift_controller.dart';
import 'package:get/get.dart';

class GiftPreviewDialogue extends StatelessWidget {
  final String reciverName;
  final String senderName;
  final String title;
  final String paymentType;
  final String city;
  final String location;
  final String message;
  GiftPreviewDialogue({super.key, required this.senderName, required this.paymentType, required this.city, required this.location, required this.message, required this.title, required this.reciverName});

  final GiftController controller = Get.find<GiftController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        child:  Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppImages.blackEye, height: 24.h, width: 24.w,),
                  SizedBox(width: 8.w,),
                  Text(
                    "Gift Preview".tr,
                    style: AppTextStyle.semiBoldBlack12().copyWith(
                      color:  Color(0xff252C32),
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h,),
              Text(
                "This is exactly how your recipient will see your message.".tr,
                style: AppTextStyle.regularBlack12().copyWith(
                  color:  Color(0xff798090),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 16.h,),
              DottedLine(
                dashLength: 4,
                dashGapLength: 4,
                lineThickness: 0.8,
                dashColor: Color(0xffD1D5DB),
              ),
              SizedBox(height: 16.h,),
              Row(
                children: [
                  SvgPicture.asset(AppImages.giftIcon, height: 24.h, width: 24.w,),
                  SizedBox(width: 8.w,),
                  Text(
                    "${"Gift For $reciverName from".tr} ${senderName.toString()}".tr,
                    style: AppTextStyle.semiBoldBlack12().copyWith(
                      color:  Color(0xff252C32),
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h,),
              KeyValueText(k: "Activity".tr, value: title.toString(),),
              SizedBox(height: 8.h,),
              KeyValueText(k: "Subscription:".tr, value: paymentType.toString(),),
              SizedBox(height: 8.h,),
              KeyValueText(k: "City:".tr, value: city.toString(),),
              SizedBox(height: 8.h,),
              KeyValueText(k: "Location:".tr, value: location.toString(),),
              SizedBox(height: 8.h,),
              SizedBox(height: 16.h,),
              CustomGradientText(text: message.toString(), wight: FontWeight.w600, size: 18.sp,)

            ],
          ),
        ),
      ),
    );
  }
}
