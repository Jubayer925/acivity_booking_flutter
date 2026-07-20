import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/bookings_and_gifts/controller/bookings_controller.dart';
import 'package:fahader1/features/bookings_and_gifts/view/widget/bookings_cat.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/recipent/view/screen/redeem_girt_screen.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../view_details/controller/details_controller.dart';
import '../../../view_details/view/screen/view_details_screen.dart';
import '../widget/booking_item_card.dart';
import '../widget/bookings_toggle_tab.dart';
import '../../../../common/widgets/skeleton.dart';
import '../widget/pdf_viewer.dart';




class BookingAndGiftScreen extends StatelessWidget {
  static const String routeName = '/booking_and_gift_screen';
  BookingAndGiftScreen({super.key});

  final BookingsController controller = Get.find<BookingsController>();
  final cats = [
    "Current",
    "Upcoming",
    "Past",
    "Cancelled"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: "Bookings & Gifts".tr, isBack: false,),
            SizedBox(height: 24.h,),
            ToggleBookingsTab(controller: controller),
            Expanded(
              child: Obx(() => controller.selectedTab.value == "bookings" ? Column(
                children: [
                  SizedBox(height: 24.h,),
                  SizedBox(
                    height: 34.h,
                    child: ListView.builder(
                      padding: EdgeInsets.only(left: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: cats.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final data = cats[index];
                        final value = data.toString();
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: BookingsCat(
                            controller: controller,
                            value: value,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 24.h,),
                  Expanded(
                    child: Obx(() {
                      final selectedType = controller.selectedCat.value.toString();
                      return controller.isLoading.value == true ? FullScreenSkeleton() :
                      (controller.bookingsModel.value?.data?.bookings?.length??0) == 0? Center(
                        child: Text(
                          "Currently No Data Available",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.mediumBlack12().copyWith(
                            color: Color(0xff252C32),
                            fontSize: 14.sp,
                          ),
                        ),
                      ) :
                       ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: controller.bookingsModel.value?.data?.bookings?.length??0,
                        itemBuilder: (context, index) {

                          final value = controller.bookingsModel.value?.data?.bookings?[index];

                          return BookingsItemsCard(
                            image: "${AppConstants.imageBase}${value?.image?.toString()??""}",
                            title: value?.name?.toString()??"",
                            status: controller.selectedCat.value.toString().tr,
                            instituteName: value?.serviceProvider?.toString()??"",
                            city: value?.city?.toString()?? "",
                            time: value?.timeSlot?.toString()??"",
                            personName: value?.childName?.toString()??"",
                            checkIn: value?.checkIn?.toString()??"",
                            onView: () {
                               final DetailsController detailsController = Get.find<DetailsController>();
                               final HomeController homeController = Get.find<HomeController>();
                               Get.toNamed(ViewDetailsScreen.routeName);
                               detailsController.getServiceDetailsData(value?.serviceId.toString()??"", homeController.userId.value.toString());
                            },
                            onInvoice: () {
                              PdfDownloader.downloadAndOpenPdf(
                                context: context,
                                url: "${AppConstants.imageBase}${value?.invoiceUrl?.toString() ?? ""}",
                                fileName: 'invoice_${value?.serviceId ?? value?.id ?? DateTime.now().millisecondsSinceEpoch}.pdf',
                                onSuccess: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('PDF opened successfully')),
                                  );
                                },
                                onError: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Failed to open PDF')),
                                  );
                                },
                              );
                            },

                            onTicket: () async {
                              PdfDownloader.downloadAndOpenPdf(
                                context: context,
                                url: "${AppConstants.imageBase}${value?.ticketsUrl?.toString() ?? ""}",
                                fileName: 'ticket_${value?.id ?? DateTime.now().millisecondsSinceEpoch}.pdf',
                                onSuccess: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Ticket opened successfully')),
                                  );
                                },
                                onError: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Failed to open ticket')),
                                  );
                                },
                              );
                            },

                            onMap: () async {
                              final Uri url = Uri.parse(value?.mapUrl.toString() ?? "");
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url, mode: LaunchMode.externalApplication);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Could not open ')),
                                );
                              }
                            },
                          );
                        },
                      );

                    })
                  ),
                ],
              )

                  : Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 24.h,),
                    Expanded(
                      child: Obx(() {
                        return controller.isLoading.value == true ? FullScreenSkeleton() :
                      ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        //physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.giftModel?.data?.bookings?.length ??0,
                        itemBuilder: (context, index) {

                          final value = controller.giftModel?.data?.bookings?[index];

                          return Padding(
                            padding: EdgeInsets.only(bottom: 12),
                            child: GestureDetector(
                              onTap: () {
                                //TODO: Need to work , when publish in app store and deep link
                                //Get.toNamed(RedeemGirtScreen.routeName);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.r),
                                  border: Border.all(
                                      width: 1, color: Color(0xffeeeeee)),
                                  color: Colors.transparent,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                        BorderRadius.circular(12.r),
                                        child: CustomNetworkImage(
                                          imageUrl:  "${AppConstants.imageBase}${value?.image?.toString()??""}",
                                          height: 167.h,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      SizedBox(height: 12.h,),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              value?.productName?.toString() ?? "",
                                              style: AppTextStyle
                                                  .semiBoldBlack12()
                                                  .copyWith(
                                                color: Colors.black,
                                                fontSize: 16.sp,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 6.w),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                              BorderRadius.circular(20),
                                              border: Border.all(
                                                width: 1,
                                                color: value?.isRedeemed == true ? Color(0xff15D776) : Color(0xffF4912E),
                                              ),
                                            ),
                                            child: Center(
                                              child: Text(
                                                value?.isRedeemed == true ? "Redeemed" : "Not Redeemed",
                                                style: AppTextStyle
                                                    .semiBoldBlack12()
                                                    .copyWith(
                                                  color: value?.isRedeemed == true ? Color(0xff15D776) : Color(0xffF4912E),
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 8.h,),
                                      Text(
                                        value?.serviceProvider?.toString() ?? "",
                                        style: AppTextStyle.regularBlack12()
                                            .copyWith(
                                          color: Color(0xff6B7280),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      SizedBox(height: 8.h,),
                                      Text(
                                        "Recipient: ${value?.recipientName?.toString() ?? ""}",
                                        style: AppTextStyle.regularBlack12()
                                            .copyWith(
                                          color: Color(0xff4A4A4A),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      SizedBox(height: 8.h,),
                                      Text(
                                        "Date : ${value?.date?.toString().split('.').first ?? ""}",
                                        style: AppTextStyle.regularBlack12().copyWith(
                                          color: const Color(0xff4A4A4A),
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );})
                    ),
                  ],
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}