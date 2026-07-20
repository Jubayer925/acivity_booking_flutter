import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/common/widgets/skeleton.dart';
import 'package:fahader1/features/home/controller/explore_by_category_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/controller/partner_controller.dart';
import 'package:fahader1/features/home/view/widget/partner_filter.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../favorite/controller/favourite_controller.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';
import '../../../favorite/view/widget/without_photo_activity_card.dart';
import '../../../filter/controller/filter_controller.dart';

class AnanChoiceScreen extends StatefulWidget {
  final String id;
  static const routeName = '/ananChoice';
   AnanChoiceScreen({super.key, required this.id});

  @override
  State<AnanChoiceScreen> createState() => _AnanChoiceScreenState();
}


class _AnanChoiceScreenState extends State<AnanChoiceScreen> {
  final ExploreByCategoryController controller = Get.find<ExploreByCategoryController>();

  final HomeController homeController = Get.find<HomeController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();
  final PartnerController partnerController = Get.find<PartnerController>();
  final FilterController filterController = Get.find<FilterController>();



  @override
  void initState() {
    // TODO: implement initState
    partnerController.getExploreBySnippetData(widget.id.toString(), "", "", "", "", "", "", "", "", "", "", "",homeController.userId.value.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final snippest = homeController.homeModel.value?.serviceSnippets?[homeController.selectedServiceSnippetIndex.value];

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          CustomAppBar(title: snippest?.name.toString() ??""),
          SizedBox(height: 4.h,),
          Expanded(child: Obx(() {
            return partnerController.isSnippetLoading.value == true? FullScreenSkeleton() :

          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          leftIcon: SvgPicture.asset(AppImages.searchIcon, height: 24.h, width: 24.w,),
                          hintText: "Search".tr,
                          onSubmitted: (value) {
                            partnerController.getExploreBySnippetData(
                                widget.id.toString(),
                                value.toString(),
                              filterController.selectedCategoryId.value.toString(),
                              filterController.selectedCityId.value.toString(),
                              filterController.priceMinController.value.text.toString(),
                              filterController.priceMaxController.value.text.toString(),
                              filterController.selectedGender.value.toString(),
                              filterController.selectedInstructorGender.value.toString(),
                              filterController.ageMinController.value.text.toString(),
                              filterController.ageMaxController.value.text.toString(),
                              filterController.specialNeed.value.toString(),
                              filterController.selectedSubscription.value.toString(),
                              homeController.userId.value.toString()
                            );
                          },
                          height: 48.h,
                          controller: controller.searchController.value,
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffD1D5DB),
                          radius: 12.0,
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PartnerFilter(
                                id:widget.id.toString(),
                              ),
                            ),
                          );
                          //Get.toNamed(PartnerFilter.routeName);
                        },
                          child: SvgPicture.asset(AppImages.filterLogo, height: 48.h, width: 48.w,))
                    ],
                  ),
                ),
                SizedBox(height: 24.h,),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${snippest?.name.toString() ?? ""} (${partnerController.snippetModel.value?.services.length??0})",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.semiBoldBlack12().copyWith(
                            color: Color(0xff000080),
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      Obx(() => GestureDetector(
                        onTap: (){
                          controller.toggleType("withoutPhoto");
                        },
                        child: SvgPicture.asset(
                          controller.selectedType.value == "withPhoto"?
                          AppImages.withoutPhotoIcon : AppImages.withoutPhotoFillIcon,
                          height: 32.h,
                          width: 32.w,
                        ),
                      )),
                      SizedBox(width: 8.w,),
                      Obx(() => GestureDetector(
                        onTap: (){
                          controller.toggleType("withPhoto");
                        },
                        child: SvgPicture.asset(
                          controller.selectedType.value == "withoutPhoto"?
                          AppImages.withPhotoIcon : AppImages.withPhotoFillIcon,
                          height: 32.h,
                          width: 32.w,
                        ),
                      )),
                    ],
                  ),
                ),
                SizedBox(height: 24.h,),
                Obx(() => SizedBox(
                  child: controller.selectedType.value == "withPhoto"?
                  SizedBox(
                    height: 570.h,
                    width: double.infinity,
                    child: CarouselSlider.builder(
                      itemCount: partnerController.snippetModel.value?.services.length??0,
                      itemBuilder: (context, index, realIndex) {

                        final data = partnerController.snippetModel.value?.services[index];

                        return WithPhotoActivityCard(
                          isFav: data?.isFavorite?? false,
                          id: data?.id?.toString() ??"",
                          onLoveTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Adding to favourite ...")));
                            favouriteController.addFavInfo(activityId: data?.id.toString()?? "");
                          },
                          onShareTap: () {},
                          mainImage: "${AppConstants.imageBase}${data?.imageUrl.toString()?? ""}",
                          time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                          calender: data?.pricingType.toString() ?? "",
                          classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                          genders: data?.childGender.toString()??"",
                          coach: data?.instructorGender.toString()??"",
                          age: data?.age.toString() ??"",
                          rating: data?.ratingAvg.toString() ?? "",
                          totalStar: data?.ratingAvg.toInt() ?? 0,
                          category: (data?.tags != null && data!.tags.isNotEmpty) ? data.tags.first : "",
                          bookings: "${"Bookings".tr} ${data?.bookings.toString()??""}",
                          title: data?.name.toString() ?? "",
                          instituteName: data?.productProvider.toString()?? "",
                          houseName: data?.city.toString() ?? "",
                          location: data?.serviceLocation.toString()??"",
                          logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                          finalPrice: data?.price.toString()?? "",
                          mainPrice: data?.regularPrice.toString() ??"",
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
                  ) :
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: partnerController.snippetModel.value?.services.length??0,
                        itemBuilder: (context, index) {
                          final data = partnerController.snippetModel.value?.services[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: WithoutPhotoActivityCard(
                              isFav: data?.isFavorite?? false,
                              id: data?.id?.toString() ??"",
                              onLoveTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Adding to favourite ...")));
                                favouriteController.addFavInfo(activityId: data?.id.toString()?? "");
                              },
                              onShareTap: () {},
                              time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                              calender: data?.pricingType.toString() ?? "",
                              classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                              genders: data?.childGender.toString()??"",
                              coach: data?.instructorGender.toString()??"",
                              age: data?.age.toString() ??"",
                              rating: data?.ratingAvg.toString() ?? "",
                              totalStar: data?.ratingAvg.toInt() ?? 0,
                              category: (data?.tags != null && data!.tags.isNotEmpty) ? data.tags.first : "",
                              bookings: "${"Bookings".tr} ${data?.bookings.toString()??""}",
                              title: data?.name.toString() ?? "",
                              instituteName: data?.productProvider.toString()?? "",
                              houseName: data?.city.toString() ?? "",
                              location: data?.serviceLocation.toString()??"",
                              logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                              finalPrice: data?.price.toString()?? "",
                              mainPrice: data?.regularPrice.toString() ??"",
                              supportLanguage: data?.language.toString()??"",
                            ),
                          ); } ),
                  ),
                )),


              ],
            ),
          );

          })

          )

        ],
      )),
    );
  }
}
