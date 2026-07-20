import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/common/widgets/gradient_text.dart';
import 'package:fahader1/features/checkout/controller/check_out_controller.dart';
import 'package:fahader1/features/gift/view/screen/gift_payment_screen.dart';
import 'package:fahader1/features/gift/view/screen/gift_preview_dialogue.dart';
import 'package:fahader1/features/gift/view/widget/gift_counter.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/gift_controller.dart';
import '../widget/send_gift_details_card.dart';
import 'package:get/get.dart';

class SendGiftDialogue extends StatelessWidget {
  SendGiftDialogue({super.key});

  final GiftController controller = Get.find<GiftController>();
  final DetailsController detailsController = Get.find<DetailsController>();
  final CheckOutController checkOutController = Get.find<CheckOutController>();

  final TextEditingController senderController = TextEditingController();
  final TextEditingController receiverController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.9,
        width: double.infinity,
        child:  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Send as a Gift".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                      color:  Color(0xff071431),
                      fontSize: 20.sp,
                    ),
                  ),
                  SizedBox(height: 4.h,),
                  Text(
                    "Fill the recipient’s details to send this activity as a gift".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                      color:  Color(0xff6B7280),
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 24.h,),
                  SendGiftLittleDetailsCard(
                    logo: "${AppConstants.imageBase}${detailsController.serviceDetailsModel?.serviceProviderIcon.toString()}",
                    instituteName: detailsController.serviceDetailsModel?.productProvider.toString() ?? "",
                    type: detailsController.serviceDetailsModel?.pricingType.toString() ?? "",
                    title: detailsController.serviceDetailsModel?.name.toString() ?? "",
                    city: detailsController.serviceDetailsModel?.city.toString() ?? "",
                    location: detailsController.serviceDetailsModel?.serviceLocation.toString() ?? "",
                    age: detailsController.serviceDetailsModel?.age.toString() ?? "",
                    gender: detailsController.serviceDetailsModel?.childGender.toString() ?? "",
                  ),
                  SizedBox(height: 24.h,),
                  RequiredTitle(title: "Your Name", isRequired: true,),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "Enter your name".tr,
                    height: 48.h,
                    controller: senderController,
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffC8C8C8),
                  ),
                  SizedBox(height: 16.h,),
                  RequiredTitle(title: "Quantity", isRequired: true,),
                  SizedBox(height: 8.h,),
                  GiftCounter(controller: controller),
                  SizedBox(height: 16.h,),
                  RequiredTitle(title: "Recipient Name", isRequired: true,),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "Enter Recipient Name".tr,
                    height: 48.h,
                    controller: receiverController,
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffC8C8C8),
                  ),
                  SizedBox(height: 16.h,),
                  RequiredTitle(title: "Recipient Email (Optional)", isRequired: false,),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "Enter Recipient Email".tr,
                    height: 48.h,
                    controller: emailController,
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffC8C8C8),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter an email".tr;
                      } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                          .hasMatch(value)) {
                        return "Please enter a valid email".tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h,),
                  RequiredTitle(title: "Recipient Phone", isRequired: true,),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "+966  55 555 5555.".tr,
                    height: 48.h,
                    controller: phoneController,
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffC8C8C8),
                  ),
                  SizedBox(height: 16.h,),
                  RequiredTitle(title: "Personal Message (Optional)", isRequired: false,),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "write a personal message to the recipient..".tr,
                    height: 120.h,
                    controller: messageController,
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffC8C8C8),
                  ),
                  SizedBox(height: 16.h,),
                  GestureDetector(
                    onTap: () {
                      if(emailController.text.isNotEmpty) {
                        if(!_formKey.currentState!.validate()) {
                          Get.snackbar("Error".tr, "Email is invalid".tr);
                          return;
                        }
                      }

                      if(senderController.text.isEmpty || receiverController.text.isEmpty || phoneController.text.isEmpty) {
                        Get.snackbar("Error".tr, "Please fill the required fields".tr);
                      } else {
                        showDialog(
                          context: context,
                          barrierDismissible: true,
                          builder: (_) => GiftPreviewDialogue(
                            reciverName: receiverController.text,
                            title: detailsController.serviceDetailsModel?.name.toString() ?? "",
                            senderName: senderController.text,
                            paymentType: detailsController.serviceDetailsModel?.pricingType.toString() ?? "",
                            city: detailsController.serviceDetailsModel?.city.toString() ?? "",
                            location: detailsController.serviceDetailsModel?.serviceLocation.toString() ?? "",
                            message: messageController.text,
                          ),
                        );
                      }
                    },
                    child: Container(
                      height: 52.h,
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
                              SvgPicture.asset(AppImages.previewEye, height: 24.h, width: 24.w,),
                              SizedBox(width: 8.w,),
                              CustomGradientText(text: "Preview".tr, wight: FontWeight.w600, size: 16.sp,)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 52.h,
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
                                    CustomGradientText(text: "Cancel".tr, wight: FontWeight.w600, size: 16.sp,)
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w,),
                      Expanded(child: CustomElevatedButton(text: "Send Gift".tr, onPressed: () async {

                        if(emailController.text.isNotEmpty) {
                          if(!_formKey.currentState!.validate()) {
                            Get.snackbar("Error".tr, "Email is invalid".tr);
                            return;
                          }
                        }

                        if(senderController.text.isEmpty || receiverController.text.isEmpty || phoneController.text.isEmpty) {
                          Get.snackbar("Error".tr, "Please fill the required fields".tr);
                        } else {
                          checkOutController.clearCartInfo();

                          bool success = await controller.giftAddToCartInfo(
                              productId: detailsController.serviceDetailsModel?.id.toString() ?? "",
                              quantity: controller.selectedItemCount.toString(),
                              receiverName: receiverController.text.toString(),
                              receiverPhone: phoneController.text.toString(),
                              receiverEmail: emailController.text.toString(),
                              message: messageController.text.toString());

                          if(success)  {
                            controller.recipientName.value = receiverController.text.toString();
                            checkOutController.getAllCartData();
                            Get.back();
                            Get.dialog(GiftPaymentDialogue());
                          }
                        }

                      }, radius: 16.0, padding: EdgeInsets.all(0), height: 52.h,))

                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class RequiredTitle extends StatelessWidget {
  final String title;
  final bool isRequired;

  const RequiredTitle({
    super.key,
    required this.title,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTextStyle.regularBlack12().copyWith(
      color: const Color(0xff4F586D),
      fontWeight: FontWeight.w400,
      fontSize: 16.sp,
    );

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: title.tr,
            style: baseStyle,
          ),
          if (isRequired)
            TextSpan(
              text: " *",
              style: baseStyle.copyWith(
                color: Colors.red,
              ),
            ),
        ],
      ),
    );
  }
}
