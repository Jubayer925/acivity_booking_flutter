import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/gradient_text.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/check_out_controller.dart';
import '../screen/checkout_screen.dart';


class CheckoutPricesCard extends StatelessWidget {
  final dynamic orderId;
  final String rewardBalance;
  final dynamic redeemAmount;
  final String subTotal;
  final String discount;
  final String redeemedAmount;
  final String vat;
  final String serviceFees;
  final String total;
   CheckoutPricesCard({
    super.key, required this.subTotal, required this.discount, required this.redeemedAmount, required this.vat, required this.serviceFees, required this.total, required this.rewardBalance, required this.redeemAmount, this.orderId,
  });

  final CheckOutController controller = Get.find<CheckOutController>();


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(width: 1, color: Color(0xffDBDBDB))
      ),
      child: Padding(padding: EdgeInsets.all(12), child: Column(
        children: [
          KeyValuePriceRow( k: "Subtotal".tr, value: subTotal,),
          SizedBox(height: 8.h,),
          KeyValuePriceRow( k: "Discount".tr, value: discount,),
          SizedBox(height: 8.h,),
          KeyValuePriceRow( k: "Redeemed Amount".tr, value: redeemedAmount,),
          SizedBox(height: 8.h,),
          KeyValuePriceRow( k: "VAT".tr, value: vat,),
          SizedBox(height: 8.h,),
          KeyValuePriceRow( k: "Service Fees".tr, value: serviceFees,),
          SizedBox(height: 8.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomGradientText(text: "Total".tr, wight: FontWeight.w500, size: 16.sp,),
              Spacer(),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  children: [
                    SvgPicture.asset(AppImages.priceIcon, height: 20.h, width: 20.w,),
                    SizedBox(width: 4.w,),
                    CustomGradientText(text: total, wight: FontWeight.w500, size: 16.sp,),
                  ],
                )),

            ],
          ),
          SizedBox(height: 8.h,),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  fieldColor: Colors.transparent,
                  borderColor: Color(0xffA6AAB5),
                  controller: controller.cuponController.value,
                  height: 40.h,
                  hintText: "Discount Code...".tr,
                ),
              ),
              SizedBox(width: 8.w,),
              Material(
                  child: CustomElevatedButton(text: "Apply".tr,
                    onPressed: () {
                    if(controller.cuponController.value.text.isEmpty) {
                      Get.snackbar("Error", "Please enter a discount code");
                      return;
                    } else {
                      controller.applyDiscountCodeInfo(orderId: orderId, code: controller.cuponController.value.text);
                    }
                    },
                    width: 70.w,radius: 8.0,
                    height: 40.h,
                    padding: EdgeInsets.zero,
                  )
              )
            ],
          ),
          SizedBox(height: 16.h,),
          (redeemAmount.toString() == "0" || redeemAmount.toString() == "" || redeemAmount.toString() == "0.0") ? SizedBox() :
          GestureDetector(
            onTap: () {
              print(redeemAmount.toString());
              print(rewardBalance.toString());
            },
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffD4EDDA),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(padding: EdgeInsets.all(12), child: Row(
                children: [

                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Anan Rewards Credit Balance".tr,
                        style: AppTextStyle.semiBoldBlack12().copyWith(
                          color:  Color(0xff0B8146),
                          fontSize: 14.sp,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "You have $rewardBalance",
                            style: AppTextStyle.semiBoldBlack12().copyWith(
                              color:  Color(0xff306429),
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 4.w,),
                          SvgPicture.asset(AppImages.greenPrice, height: 16.h, width: 16.w,)
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "Redeemable amount $redeemAmount",
                            style: AppTextStyle.semiBoldBlack12().copyWith(
                              color:  Color(0xff306429),
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(width: 4.w,),
                          SvgPicture.asset(AppImages.greenPrice, height: 16.h, width: 16.w,)
                        ],
                      ),
                    ],
                  )),
                  SizedBox(width: 5.w,),
                  GestureDetector(
                    onTap: () async {
                      if(orderId!= null && redeemAmount > 1) {
                        if(kDebugMode) {
                          print("=========sending order id is: ${orderId.toString()}");
                          print("=========sending redeem amount is: ${redeemAmount.toString()}");
                        }
                        bool success = await controller.redeemInfo(
                            orderId: orderId, amount: redeemAmount);
                      }
                    },
                      child: Image.asset(AppImages.reddem, height: 30.h, width: 80.w,)),
                ],
              ),),
            ),
          )
        ],
      ),),
    );
  }
}