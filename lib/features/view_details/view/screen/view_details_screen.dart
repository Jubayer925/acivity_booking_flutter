import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/skeleton.dart';
import 'package:fahader1/common/widgets/unauthorized_dialogue.dart';
import 'package:fahader1/features/checkout/controller/check_out_controller.dart';
import 'package:fahader1/features/checkout/view/screen/checkout_screen.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/gift/view/screen/send_gift_screen.dart';
import 'package:fahader1/features/view_details/controller/details_controller.dart';
import 'package:fahader1/features/view_details/view/widget/details_photo_card.dart';
import 'package:fahader1/features/view_details/view/widget/details_title_location_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../common/button/gift_button.dart';
import '../../../../common/widgets/gradient_text.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';
import 'package:get/get.dart';
import '../widget/counter.dart';
import '../widget/details_time_date_select.dart';
import '../widget/flexible_card.dart';
import '../widget/key_value_box.dart';
import '../widget/map_and_contact.dart';
import '../widget/price_row.dart';

class ViewDetailsScreen extends StatelessWidget {
  static const routeName = '/view-details';
  ViewDetailsScreen({super.key});

  final DetailsController controller = Get.find<DetailsController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();
  final CheckOutController checkOutController = Get.find<CheckOutController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: "View Details".tr, customOnBack: () {
            controller.selectedItemCount.value = 1;
            Get.back();
          },),
          SizedBox(height: 4.h,),
          Expanded(child: Obx( () {
            final apiData = controller.serviceDetailsModel;
            return controller.isLoading.value == true ? FullScreenSkeleton() :

          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 20), child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DetailsPhotoCard(
                      onLoveTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Adding to favourite ...")));
                        favouriteController.addFavInfo(activityId: apiData?.id.toString()??"");
                      },
                      onShareTap: () {},
                      time: "${apiData?.serviceHourDuration?.toString() ??""} ${"Hour".tr}",
                      calender: apiData?.pricingType?.toString() ??"",
                      classes: "${apiData?.numberOfClass} ${"Classes".tr}",
                      genders: apiData?.childGender?.toString() ??"",
                      coach: "${apiData?.instructorGender} Coach",
                      age: apiData?.age?.toString() ??"",
                      rating: apiData?.ratingAvg?.toString() ??"",
                      totalStar: apiData?.ratingAvg?.toInt()?? 0,
                      category: (apiData?.tags != null && apiData!.tags!.isNotEmpty) ? apiData.tags!.first.toString() : "",
                      bookings: "${"Bookings".tr} ${apiData?.bookings.toString()??""}",
                      supportLanguage: apiData?.language?.toString() ??"",
                    ),
                    SizedBox(height: 20.h,),
                    DetailsTitleLocationCard(
                      title: apiData?.name?.toString() ??"",
                      instituteName: apiData?.productProvider?.toString() ??"",
                      houseName: apiData?.city?.toString() ??"",
                      location: apiData?.serviceLocation?.toString() ??"",
                      logo: "${AppConstants.imageBase}${apiData?.serviceProviderIcon?.toString()?? ""}",
                    ),
                    SizedBox(height: 20.h,),
                    apiData?.scheduleType?.toString() == "fixed"? DetailsTimeDateSelect(controller: controller) : SizedBox(),
                    SizedBox(height: 20.h,),
                    PriceRow(
                      finalPrice: apiData?.price?.toString() ??"",
                      mainPrice: apiData?.regularPrice?.toString() ??"",
                      offer: apiData?.offer?.toString()??"",
                    ),
                    SizedBox(height: 8.h,),
                    Counter(controller: controller),
                    SizedBox(height: 20.h,),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(width: 1, color: Color(0xffDBDBDB))
                      ),
                      child: Padding(padding: EdgeInsetsGeometry.all(12), child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(AppImages.tabbyIcon, height: 20.h, width: 50.w,),
                          SizedBox(height: 8.h,),
                          Text(
                            "Split into ${apiData?.splitInto??""} payments of",
                            style: AppTextStyle.mediumBlack12().copyWith(
                              color:  Color(0xff252C32),
                              fontSize: 18.sp,
                            ),
                          ),
                          SizedBox(height: 6.h,),
                          Row(
                            children: [
                              Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Row(
                                children: [
                                  SvgPicture.asset(AppImages.priceIcon, height: 32.h, width: 32.w,),
                                  SizedBox(width: 2.w,),
                                  CustomGradientText(text: apiData?.splitAmount?.toString() ??"", wight: FontWeight.w700, size: 24.sp,),
                                  SizedBox(width: 2.w,),
                                ],
                              )),
                              Text(
                                "interest-free".tr,
                                style: AppTextStyle.regularBlack12().copyWith(
                                  color:  Color(0xff050505),
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h,),
                          GestureDetector(
                            onTap: () async {
                              final Uri url = Uri.parse(apiData?.learnMoreUrl.toString()??"");
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url, mode: LaunchMode.externalApplication);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Could not open ')),
                                );
                              }
                            },
                            child: Text(
                              "Learn More".tr,
                              style: AppTextStyle.mediumBlack12().copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xff0084FF),
                                color:  Color(0xff0084FF),
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ],
                      ),),
                    ),
                    SizedBox(height: 20.h,),
                    apiData?.scheduleType.toString() == "fixed"? SizedBox() : FlexibleCard(),

                    SizedBox(height: 20.h,),
                    Row(
                      children: [
                        Expanded(
                          child: GiftButton(
                            title: "Gift".tr,
                            onTap: () {
                              if(controller.userType.value == "guest") {
                                showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (_) => GuestAccessDialog(),
                                );

                                return;
                              }

                              showDialog(
                                context: context,
                                barrierDismissible: true,
                                builder: (_) => SendGiftDialogue(),
                              );

                            },
                            icon: AppImages.whiteGift,
                          ),
                        ),
                        SizedBox(width: 18.w,),
                        Expanded(
                          child: GiftButton(
                            title: "Book Now".tr,
                            onTap: () async {

                              if(controller.userType.value == "guest") {
                                showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (_) => GuestAccessDialog(),
                                );

                                return;
                              }

                              /// ✅ VALIDATION ONLY FOR BOOK NOW
                              if (apiData?.scheduleType?.toString() == "fixed") {
                                if (!controller.validateDateAndTime()) return;
                              }

                              bool success = await controller.addToCartInfo(
                                productId: controller.serviceDetailsModel?.id?.toString() ?? "",
                                quantity: controller.selectedItemCount.toString(),
                                scheduleId: controller.selectedScheduleId.toString(),
                                timeSlotId: controller.selectedTimeSlotId.toString(),
                              );

                              if (success) {
                                checkOutController.getAllCartData();
                                controller.selectedItemCount.value = 1;
                                Get.toNamed(CheckoutScreen.routeName);
                              }
                            },
                            defaultIcon: Icon(
                              Icons.arrow_forward_ios_outlined,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),

                      ],
                    ),
                    SizedBox(height: 20.h,),
                    Obx(
                          () {
                        final isExpanded = controller.isDescriptionExpanded.value;
                        final text = apiData?.description?.toString() ?? "";

                        // Calculate if text is long enough for "Read More"
                        final linesLimit = 4;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              text,
                              maxLines: isExpanded ? null : linesLimit,
                              overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                              style: AppTextStyle.regularBlack12().copyWith(
                                color: Color(0xff071431),
                                fontSize: 14.sp,
                              ),
                            ),
                            // Only show Read More if text is long
                            if (text.split('\n').length > linesLimit || text.length > 100)
                              GestureDetector(
                                onTap: controller.toggleDescriptionExpanded,
                                child: Padding(
                                  padding: EdgeInsets.only(top: 2.h),
                                  child: Text(
                                    isExpanded ? "Read Less..." : "Read More...".tr,
                                    style: TextStyle(
                                      color: Color(0xFFEC387D),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 20.h,),
                    KeyValueBox(
                      specialNeeds: apiData?.acceptsSpecialNeeds?.toString() ??"",
                      parental: apiData?.parentalInvolvement?.toString() ??"",
                      instruction: apiData?.instructions?.toString() ??"",
                    ),
                    SizedBox(height: 20.h,),
                    MapAndContact(
                      mapLink: apiData?.viewOnMap?.toString() ??"",
                      contactLink: apiData?.contactUs?.toString() ??""
                    ),


                    SizedBox(height: 20.h,),
                    Text(
                      "Similar Activities".tr,
                      style: AppTextStyle.semiBoldBlack12().copyWith(
                        color:  Color(0xff000080),
                        fontSize: 20.sp,
                      ),
                    ),
                  ],
                ),),

                SizedBox(height: 12.h,),
                SizedBox(
                  height: 570.h,
                  width: double.infinity,
                  child: CarouselSlider.builder(
                    itemCount: apiData?.similarActivities?.length ?? 0,
                    itemBuilder: (context, index, realIndex) {

                      final data = apiData?.similarActivities?[index];

                      return WithPhotoActivityCard(
                        id: data?.id?.toString() ??"",
                        onLoveTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Adding to favourite ...")));
                          favouriteController.addFavInfo(activityId: data?.id.toString()??"");
                        },
                        onShareTap: () {},
                        isFav: data?.isFavorite?? false,
                        mainImage: "${AppConstants.imageBase}${data?.imageUrl?.toString()?? ""}",
                        time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                        calender: data?.pricingType?.toString() ?? "",
                        classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                        genders: data?.childGender?.toString()??"",
                        coach: "${data?.instructorGender} ",
                        age: data?.age?.toString() ??"",
                        rating: data?.ratingAvg?.toString() ?? "",
                        totalStar: data?.ratingAvg?.toInt() ?? 0,
                        category: (data?.tags?.isNotEmpty == true) ? data!.tags!.first : "",
                        bookings: "${"Bookings".tr} ${data?.bookings?.toString()??""}",
                        title: data?.name.toString()??"" ,
                        instituteName: data?.productProvider?.toString()?? "",
                        houseName: data?.city?.toString() ?? "",
                        location: data?.serviceLocation?.toString() ??"",
                        logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                        finalPrice: data?.price?.toString()?? "",
                        mainPrice: data?.regularPrice?.toString() ??"",
                        supportLanguage: data?.language.toString()??"",
                        offer: data?.offer.toString()??"",
                      );
                    },
                    options: CarouselOptions(
                      autoPlay: false,
                      height: 670.h,
                      enlargeCenterPage: true,
                      viewportFraction: 0.8,
                    ),
                  ),
                ),
                SizedBox(height: 30.h,)
              ],
            ),
          ); })

          )
        ],
      )),
    );
  }
}

