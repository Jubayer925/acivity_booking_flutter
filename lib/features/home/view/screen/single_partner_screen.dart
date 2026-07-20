import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/common/widgets/custom_app_bar.dart';
import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/features/home/controller/partner_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/skeleton.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../favorite/controller/favourite_controller.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';
import '../../controller/home_controller.dart';

class SinglePartnerScreen extends StatefulWidget {
  static const routeName = '/singlePartner';

  final String partnerId;
  //final String partnerName;
  //final String imageLink;

  const SinglePartnerScreen({
    super.key,
    required this.partnerId,
    // required this.partnerName,
    // required this.imageLink,
  });

  @override
  State<SinglePartnerScreen> createState() => _SinglePartnerScreenState();
}

class _SinglePartnerScreenState extends State<SinglePartnerScreen> {
  final PartnerController controller = Get.find<PartnerController>();
  final HomeController homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();

    // set initial data
    // controller.partnerName.value = widget.partnerName;
    // controller.imageLink.value = widget.imageLink;

    // API call
    controller.getPartnerData(widget.partnerId, homeController.userId.value.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: "Anan's Partner".tr),
            SizedBox(height: 4.h),
            Expanded(
              child: Obx(() {
              return controller.isPartnerLoading.value == true ? FullScreenSkeleton() :

              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),

                    /// Partner info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 130.w,
                          decoration: BoxDecoration(
                            border: Border.all(width: 1, color: const Color(0xffEFEFEF)),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Container(
                                  height: 40.h,
                                  width: 40.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(width: 0.75, color: const Color(0xffefefef)),
                                  ),
                                  child: CustomNetworkImage(
                                    imageUrl: "${AppConstants.imageBase}${controller.partnerModel.value?.imageUrl.toString()??""}",
                                    fit: BoxFit.contain,
                                    borderRadius: 40,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  controller.partnerModel.value?.name.toString()??"",
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.mediumBlack12().copyWith(
                                    color: const Color(0xff000080),
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    /// Content
                    Obx(() {
                      // if (controller.isPartnerLoading.value) {
                      //   return Padding(
                      //     padding: const EdgeInsets.symmetric(horizontal: 20),
                      //     child: ListView.builder(
                      //       shrinkWrap: true,
                      //       physics: const NeverScrollableScrollPhysics(),
                      //       itemCount: 6,
                      //       itemBuilder: (_, __) => skeletonCard(50.h),
                      //     ),
                      //   );
                      // }
                      final partner = controller.partnerModel.value;
                      if (partner == null) return const SizedBox.shrink();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              partner.description ?? "",
                              style: AppTextStyle.regularBlack12().copyWith(
                                color: const Color(0xff252C32),
                                fontSize: 10.sp,
                              ),
                            ),
                          ),

                          SizedBox(height: 24.h),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              "${"Total Services".tr} (${partner.totalServices})",
                              style: AppTextStyle.semiBoldBlack12().copyWith(
                                color: const Color(0xff000080),
                                fontSize: 20.sp,
                              ),
                            ),
                          ),

                          SizedBox(height: 12.h),

                          SizedBox(
                            height: 570.h,
                            child: CarouselSlider.builder(
                              itemCount: partner.services.length,
                              itemBuilder: (context, index, _) {
                                final data = partner.services[index];
                                final fav = Get.find<FavouriteController>();

                                return WithPhotoActivityCard(
                                  isFav: data.isFavorite??false,
                                  id: data.id.toString(),
                                  onShareTap: () {},
                                  onLoveTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Adding to favourite ...")),
                                    );
                                    fav.addFavInfo(activityId: data.id.toString());
                                  },
                                  mainImage: "${AppConstants.imageBase}${data.imageUrl ?? ""}",
                                  time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                  calender: data.pricingType?.toString() ?? "",
                                  classes: "${data.numberOfClass.toString()} ${"Classes".tr}",
                                  genders: data.childGender ?? "",
                                  coach: data.instructorGender ?? "",
                                  age: data.age ?? "",
                                  rating: data.ratingAvg?.toString() ?? "",
                                  totalStar: data.ratingAvg?.toInt() ?? 0,
                                  category: data.tags.isNotEmpty ? data.tags.first : "",
                                  bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                  title: data.name ?? "",
                                  instituteName: data.serviceProvider ?? "",
                                  houseName: data.city ?? "",
                                  location: data.serviceLocation ?? "",
                                  logo: "${AppConstants.imageBase}${data.serviceProviderIcon ?? ""}",
                                  finalPrice: data.price?.toString() ?? "",
                                  mainPrice: data.regularPrice?.toString() ?? "",
                                  supportLanguage: data.language ?? "",
                                  offer: data.offer.toString(),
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
                        ],
                      );
                    }),

                    SizedBox(height: 20.h),
                  ],
                ),
              ); }),
            ),
          ],
        ),
      ),
    );
  }
}
