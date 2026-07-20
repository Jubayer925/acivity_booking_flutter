import 'package:dotted_line/dotted_line.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/checkout/controller/check_out_controller.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/helper/tap_payment_ck_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/gradient_text.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../checkout/view/screen/checkout_screen.dart';
import '../../controller/gift_controller.dart';
import 'package:get/get.dart';

class GiftPaymentDialogue extends StatelessWidget {
  GiftPaymentDialogue({super.key});

  final GiftController controller = Get.find<GiftController>();
  final CheckOutController checkOutController = Get.find<CheckOutController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        width: double.infinity,
        child: Obx(() {
          final apiData = checkOutController.cartModel;
          return checkOutController.isLoading.value == true
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ClipOval(
                              child: CustomNetworkImage(
                                imageUrl:
                                "${AppConstants.imageBase}${apiData?.orderLines?[0].serviceProviderIcon ?? ""}",
                                height: 36.h,
                                width: 36.w,
                                fit: BoxFit.cover,
                              )),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              apiData?.orderLines?[0].productProvider ?? "",
                              style: AppTextStyle.regularBlack12()
                                  .copyWith(
                                color: Color(0xff6B7280),
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(16)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              child: Text(
                                apiData?.orderLines?[0].pricingType ?? "",
                                style: AppTextStyle.mediumBlack12()
                                    .copyWith(
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 8.h),
                      DottedLine(
                        dashLength: 4,
                        dashGapLength: 4,
                        lineThickness: 0.8,
                        dashColor: Color(0xffD1D5DB),
                      ),
                      SizedBox(height: 8.h),
                      KeyValueText(
                        k: "Activity".tr,
                        value: apiData?.orderLines?[0].product ?? "",
                      ),
                      SizedBox(height: 8.h),
                      KeyValueText(
                        k: "City".tr,
                        value: apiData?.orderLines?[0].city ?? "",
                      ),
                      SizedBox(height: 8.h),
                      KeyValueText(
                        k: "Location".tr,
                        value: apiData?.orderLines?[0].location ?? "",
                      ),
                      SizedBox(height: 8.h),
                      KeyValueText(
                        k: "Group Age".tr,
                        value: apiData?.orderLines?[0].ageGroup ?? "",
                      ),
                      SizedBox(height: 8.h),
                      KeyValueText(
                        k: "Recipient:".tr,
                        value: controller.recipientName.value.toString(),
                      ),
                      SizedBox(height: 8.h),
                      KeyValuePriceRow(
                        k: "VAT".tr,
                        value: apiData?.amountDetails?.totalVat.toString() ?? "",
                      ),
                      SizedBox(height: 8.h),
                      KeyValuePriceRow(
                        k: "Service Fees".tr,
                        value: apiData?.amountDetails?.serviceFees.toString() ?? "",
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomGradientText(
                            text: "Total".tr,
                            wight: FontWeight.w500,
                            size: 16.sp,
                          ),
                          Spacer(),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppImages.priceIcon,
                                  height: 20.h,
                                  width: 20.w,
                                ),
                                SizedBox(width: 4.w),
                                CustomGradientText(
                                  text: apiData?.amountDetails?.totalAmount.toString() ?? "",
                                  wight: FontWeight.w500,
                                  size: 16.sp,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 40.h),
                      Material(
                        color: Colors.transparent,
                        child: CustomElevatedButton(
                          text: "Pay Now".tr,
                          height: 52.h,
                          onPressed: () async {
                            bool success = await controller.giftCheckoutInfo();

                            if (success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Please wait for the payment...".tr)));
                              createTapCharge(
                                context,
                                controller.totalAmount.value.toString(),
                                controller.orderId.value.toString(),
                                controller.invoiceId.value.toString(),
                                checkOutController,
                              );
                            } else {
                              Get.snackbar("Error".tr, "Something went wrong".tr);
                            }
                          },
                          radius: 16.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
