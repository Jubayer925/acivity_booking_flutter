import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/features/checkout/controller/payment_controller.dart';
import 'package:fahader1/features/checkout/view/widget/payment_success_dialogue.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';

class PaymentScreen extends StatelessWidget {
  static const routeName = '/payment';
   PaymentScreen({super.key});

  final PaymentController controller = Get.put(PaymentController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Payment"),
          SizedBox(height: 24.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(width: 1, color: Color(0xffDBDBDB))
              ),
              child: Padding(padding: EdgeInsets.all(12), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Payment Method",
                    style: AppTextStyle.semiBoldBlack12().copyWith(
                      color:  Color(0xff071431),
                      fontSize: 20.sp,
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  Obx(() => GestureDetector(
                    onTap: () {
                      controller.toggleMethod("card");
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(controller.selectedMethod.value == "card" ? AppImages.selectFill : AppImages.selectBlank, height: 24.h, width: 24.w,),
                        SizedBox(width: 12.w,),
                        SvgPicture.asset(AppImages.card, height: 20.h, width: 20.w,),
                        SizedBox(width: 8.w,),
                        Text(
                          "Card",
                          style: AppTextStyle.regularBlack12().copyWith(
                            color:  Color(0xff071431),
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  )),
                  SizedBox(height: 12.h,),
                  Obx(() => GestureDetector(
                    onTap: () {
                      controller.toggleMethod("paypal");
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(controller.selectedMethod.value == "paypal" ? AppImages.selectFill : AppImages.selectBlank, height: 24.h, width: 24.w,),
                        SizedBox(width: 12.w,),
                        SvgPicture.asset(AppImages.paypal, height: 20.h, width: 20.w,),
                        SizedBox(width: 8.w,),
                        Text(
                          "Paypal",
                          style: AppTextStyle.regularBlack12().copyWith(
                            color:  Color(0xff071431),
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  )),
                  SizedBox(height: 12.h,),
                Obx(() => GestureDetector(
                    onTap: () {
                      controller.toggleMethod("stripe");
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(controller.selectedMethod.value == "stripe" ? AppImages.selectFill : AppImages.selectBlank, height: 24.h, width: 24.w,),
                        SizedBox(width: 12.w,),
                        SvgPicture.asset(AppImages.stripe, height: 20.h, width: 47.w,),
                      ],
                    )),
                  ),
                  SizedBox(height: 16.h,),
                  Obx(() => SizedBox(
                    child: controller.selectedMethod.value == "card" ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Card Number",
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color:  Color(0xff1F243E),
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 8.h,),
                        CustomTextField(
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffA6AAB5),
                          height: 48.h,
                          hintText: "1234  1234  1234  1234",
                        ),
                        SizedBox(height:  16.h),
                        Row(
                          children: [
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Expiration Date",
                                  style: AppTextStyle.mediumBlack12().copyWith(
                                    color:  Color(0xff1F243E),
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 8.h,),
                                CustomTextField(
                                  fieldColor: Colors.transparent,
                                  borderColor: Color(0xffA6AAB5),
                                  height: 48.h,
                                  hintText: "MM / YY",
                                ),
                              ],
                            )),
                            SizedBox(width: 12.h,),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Security Code",
                                  style: AppTextStyle.mediumBlack12().copyWith(
                                    color:  Color(0xff1F243E),
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 8.h,),
                                CustomTextField(
                                  fieldColor: Colors.transparent,
                                  borderColor: Color(0xffA6AAB5),
                                  height: 48.h,
                                  hintText: "CVC",
                                ),
                              ],
                            )),

                          ],
                        ),

                      ],
                    ) : SizedBox(),
                  )),
                  SizedBox(height: 16.h,),
                  Material(
                      color: Colors.transparent,
                      child: CustomElevatedButton(text: "Pay Now", onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return PaymentSuccessDialogue(
                            );
                          },
                        );
                      }, radius: 16.0,))

                ],
              ),),
            ),
          )
        ],
      )),
    );
  }
}
