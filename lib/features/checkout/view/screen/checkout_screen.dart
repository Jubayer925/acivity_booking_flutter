import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/skeleton.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/checkout/controller/check_out_controller.dart';
import 'package:fahader1/features/checkout/view/widget/ckout_item_detail_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:fahader1/util/helper/tap_payment_ck_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';
import '../../../home/controller/home_controller.dart';
import '../widget/checkout_prices_card.dart';

class CheckoutScreen extends StatefulWidget {
  static const routeName = '/checkout';
   const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CheckOutController controller = Get.find<CheckOutController>();

  @override
  void initState() {
    // TODO: implement initState
    controller.getAllCartData();
    controller.getChildForCartData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "Checkout".tr, customOnBack: () {
            final HomeController homeController = Get.find<HomeController>();
            homeController.getUserHomeData();
            Get.back();
          },),
          SizedBox(height: 4.h,),
          Expanded(child: Obx( () {
            final apiData = controller.cartModel;
            final amountDetails = apiData?.amountDetails;

          return controller.isLoading.value == true ? FullScreenSkeleton() :
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  CkoutItemDetailCard(controller: controller),
                  SizedBox(height: 10.h,),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.end,
                  //   children: [
                  //     GestureDetector(
                  //       onTap: () {
                  //         controller.clearCartInfo();
                  //       },
                  //         child: CustomGradientText(text: "Clear All?", wight: FontWeight.w500, size: 16.sp,)),
                  //   ],
                  // ),
                  // SizedBox(height: 10.h,),
                  CheckoutPricesCard(
                    subTotal: amountDetails?.subtotalAmount?.toString() ??"",
                    discount: amountDetails?.totalDiscount?.toString() ??"",
                    redeemedAmount: amountDetails?.redeemedAmount?.toString() ??"",
                    vat: amountDetails?.totalVat?.toString() ??"",
                    serviceFees: amountDetails?.serviceFees?.toString() ??"",
                    total: amountDetails?.totalAmount?.toString() ??"",
                    redeemAmount: controller.cartModel?.rewards?.redeemableAmount??0.0,
                    rewardBalance: controller.cartModel?.rewards?.rewardBalance.toString() ??"",
                    orderId: controller.cartModel?.orderId,
                  ),
                  SizedBox(height: 24.h,),
                  CustomElevatedButton(text: "Checkout".tr, onPressed: () async {

                    bool success = await controller.cartCheckoutInfo(
                        orderId: controller.cartModel!.orderId.toString(), totalAmount: amountDetails?.totalAmount);

                    if(success) {

                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please wait for the payment page ...")));
                      createTapCharge(context, amountDetails?.totalAmount, controller.cartModel?.orderId, controller.invoiceId, controller);

                    }

                    // Get.toNamed(PaymentScreen.routeName);
                  }, radius: 20.0,),
                  SizedBox(height: 12.h,),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(UserBottomNavScreen.routeName);
                    },
                    child: Container(
                      height: 52.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFF4912E),
                            Color(0xFFEC387D),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(1),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(
                                child: Text(
                                  "Continue shopping".tr,
                                  style: AppTextStyle.semiBoldBlack12()
                                      .copyWith(
                                    color: const Color(0xffF06A51),
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h,),
                ],
              ),
            ),
          ); } )

          )
        ],
      )),
    );
  }
}



class KeyValuePriceRow extends StatelessWidget {
  final String k;
  final String value;
  const KeyValuePriceRow({
    super.key, required this.k, required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              k,
              style: AppTextStyle.regularBlack12().copyWith(
                color:  Color(0xff404A60),
                fontSize: 14.sp,
              ),
            ),
            Spacer(),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                children: [
                  SvgPicture.asset(AppImages.blackPriceIcon, height: 20.h, width: 20.w,),
                  SizedBox(width: 4.w,),
                  Text(
                    value,
                    textAlign: TextAlign.end,
                    style: AppTextStyle.mediumBlack12().copyWith(
                      color:  Color(0xff071431),
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ))


          ],
        ),
        SizedBox(height: 8.h,),
        DottedLine(
          dashLength: 4,
          dashGapLength: 4,
          lineThickness: 0.8,
          dashColor: Color(0xffD1D5DB),
        ),
      ],
    );
  }
}

class KeyValueText extends StatelessWidget {
  final String k;
  final String value;
  const KeyValueText({
    super.key, required this.k, required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              k,
              style: AppTextStyle.regularBlack12().copyWith(
                color:  Color(0xff404A60),
                fontSize: 14.sp,
              ),
            ),
            SizedBox(width: 10.w,),
            Expanded(child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyle.mediumBlack12().copyWith(
                color:  Color(0xff071431),
                fontSize: 16.sp,
              ),
            ),)
          ],
        ),
        SizedBox(height: 8.h,),
        DottedLine(
          dashLength: 4,
          dashGapLength: 4,
          lineThickness: 0.8,
          dashColor: Color(0xffD1D5DB),
        ),
      ],
    );
  }
}
