import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/filter/controller/filter_controller.dart';
import 'package:fahader1/features/filter/view/screen/pop_filter_screen.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/controller/search_product_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';
import '../../../favorite/view/widget/without_photo_activity_card.dart';

class SearchScreen extends StatefulWidget {
  static const routeName = '/searchScreen';
  final bool shouldRefresh;

  SearchScreen({super.key, this.shouldRefresh = false});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final SearchProductController searchProductController = Get.find<SearchProductController>();
  final FilterController filterController = Get.find<FilterController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();
  final HomeController homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    // Delay the initial search to avoid build conflicts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performInitialSearch();
    });
  }

  @override
  void didUpdateWidget(SearchScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.shouldRefresh) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _performSearchWithFilter();
      });
    }
  }

  void _performInitialSearch() {
    // Perform initial search with current filter values
    searchProductController.getSearchProduct(
      searchProductController.searchController.value.text.toString(),
      filterController.selectedCategoryId.value.toString(),
      filterController.selectedCityId.value.toString(),
      filterController.priceMinController.value.text.toString(),
      filterController.priceMaxController.value.text.toString(),
      filterController.selectedGender.value.toString(),
      filterController.selectedInstructorGender.value.toString(),
      filterController.ageMinController.value.text.toString(),
      filterController.ageMaxController.value.text.toString(),
      filterController.specialNeed.value.toString(),
      filterController.selectedSubscription.value.toString() == "Hourly"? "hourly" :
      filterController.selectedSubscription.value.toString() == "Daily"? "daily" :
      filterController.selectedSubscription.value.toString() == "Weekly"? "weekly" :
      filterController.selectedSubscription.value.toString() == "Monthly"? "monthly" :
      filterController.selectedSubscription.value.toString() == "One Time"? "one_time" : "",
      homeController.userId.value.toString()
    );
  }

  void _performSearchWithFilter() {
    // Perform search with current filter values
    searchProductController.getSearchProduct(
      searchProductController.searchController.value.text.toString(),
      filterController.selectedCategoryId.value.toString(),
      filterController.selectedCityId.value.toString(),
      filterController.priceMinController.value.text.toString(),
      filterController.priceMaxController.value.text.toString(),
      filterController.selectedGender.value.toString(),
      filterController.selectedInstructorGender.value.toString(),
      filterController.ageMinController.value.text.toString(),
      filterController.ageMaxController.value.text.toString(),
      filterController.specialNeed.value.toString(),
      filterController.selectedSubscription.value.toString() == "Hourly"? "hourly" :
      filterController.selectedSubscription.value.toString() == "Daily"? "daily" :
      filterController.selectedSubscription.value.toString() == "Weekly"? "weekly" :
      filterController.selectedSubscription.value.toString() == "Monthly"? "monthly" :
      filterController.selectedSubscription.value.toString() == "One Time"? "one_time" : "",
        homeController.userId.value.toString()
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              title: "Search Product".tr,
              customOnBack: () {
                // Clear search and filter when going back
                searchProductController.searchController.value.clear();
                Get.toNamed(UserBottomNavScreen.routeName);
              },
            ),
            SizedBox(height: 4.h),
            Expanded(
              child: Obx(() {
                return searchProductController.isLoading.value == true
                    ? FullScreenSkeleton()
                    : SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                leftIcon: SvgPicture.asset(
                                  AppImages.searchIcon,
                                  height: 24.h,
                                  width: 24.w,
                                ),
                                hintText: "Search".tr,
                                onSubmitted: (value) {
                                  print(value.toString());
                                  searchProductController.getSearchProduct(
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
                                    filterController.selectedSubscription.value.toString() == "Hourly"? "hourly" :
                                    filterController.selectedSubscription.value.toString() == "Daily"? "daily" :
                                    filterController.selectedSubscription.value.toString() == "Weekly"? "weekly" :
                                    filterController.selectedSubscription.value.toString() == "Monthly"? "monthly" :
                                    filterController.selectedSubscription.value.toString() == "One Time"? "one_time" : "",
                                      homeController.userId.value.toString()
                                  );
                                },
                                controller: searchProductController.searchController.value,
                                height: 48.h,
                                fieldColor: Colors.transparent,
                                borderColor: Color(0xffD1D5DB),
                                radius: 12.0,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () async {
                                // Navigate to filter and wait for result
                                await Get.toNamed(PopFilter.routeName);
                                // After returning from filter, refresh search
                               // _performSearchWithFilter();
                              },
                              child: SvgPicture.asset(
                                AppImages.filterLogo,
                                height: 48.h,
                                width: 48.w,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              "Search Result's".tr,
                              style: AppTextStyle.semiBoldBlack12().copyWith(
                                color: Color(0xff000080),
                                fontSize: 20.sp,
                              ),
                            ),
                            Spacer(),
                            Obx(() => GestureDetector(
                              onTap: () {
                                searchProductController.toggleType("withoutPhoto");
                              },
                              child: SvgPicture.asset(
                                searchProductController.selectedType.value == "withPhoto"
                                    ? AppImages.withoutPhotoIcon
                                    : AppImages.withoutPhotoFillIcon,
                                height: 32.h,
                                width: 32.w,
                              ),
                            )),
                            SizedBox(width: 8.w),
                            Obx(() => GestureDetector(
                              onTap: () {
                                searchProductController.toggleType("withPhoto");
                              },
                              child: SvgPicture.asset(
                                searchProductController.selectedType.value == "withoutPhoto"
                                    ? AppImages.withPhotoIcon
                                    : AppImages.withPhotoFillIcon,
                                height: 32.h,
                                width: 32.w,
                              ),
                            )),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Obx(() => SizedBox(
                        child: searchProductController.selectedType.value == "withPhoto"
                            ? SizedBox(
                          height: 570.h,
                          width: double.infinity,
                          child: CarouselSlider.builder(
                            itemCount: searchProductController.searchProductModel.value?.services.length ?? 0,
                            itemBuilder: (context, index, realIndex) {
                              final data = searchProductController.searchProductModel.value?.services[index];

                              return WithPhotoActivityCard(
                                isFav: data?.isFavorite??false,
                                id: data?.id.toString() ?? "",
                                onLoveTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text("Adding to favourite ...")));
                                  favouriteController.addFavInfo(activityId: data?.id.toString() ?? "");
                                },
                                onShareTap: () {},
                                mainImage: "${AppConstants.imageBase}${data?.imageUrl.toString() ?? ""}",
                                time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                                calender: data?.pricingType.toString() ?? "",
                                classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                                genders: data?.childGender.toString() ?? "",
                                coach: "${data?.instructorGender.toString()}",
                                age: data?.age.toString() ?? "",
                                rating: data?.ratingAvg.toString() ?? "",
                                totalStar: data?.ratingAvg.toInt() ?? 0,
                                category: data?.tags.isNotEmpty == true ? data?.tags[0].toString() ?? "" : "",
                                bookings: "${"Bookings".tr} ${data?.bookings.toString()??""}",
                                title: data?.name.toString() ?? "",
                                instituteName: data?.productProvider.toString() ?? "",
                                houseName: data?.city.toString() ?? "",
                                location: data?.serviceLocation.toString() ?? "",
                                logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                                finalPrice: data?.price.toString() ?? "",
                                mainPrice: data?.regularPrice.toString() ?? "",
                                supportLanguage: data?.language.toString() ?? "",
                                offer: data?.offer.toString() ?? "",
                              );
                            },
                            options: CarouselOptions(
                              autoPlay: false,
                              height: 670.h,
                              enlargeCenterPage: true,
                              viewportFraction: 0.8,
                            ),
                          ),
                        )
                            : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: searchProductController.searchProductModel.value?.services.length ?? 0,
                              itemBuilder: (context, index) {
                                final data = searchProductController.searchProductModel.value?.services[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: WithoutPhotoActivityCard(
                                    isFav: data?.isFavorite??false,
                                    id: data?.id.toString() ?? "",
                                    onShareTap: () {},
                                    onLoveTap: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Adding to favourite ...")));
                                      favouriteController.addFavInfo(activityId: data?.id.toString() ?? "");
                                    },
                                    time: "${data?.serviceHourDuration.toString()} ${"Hours".tr}",
                                    calender: data?.pricingType.toString() ?? "",
                                    classes: "${data?.numberOfClass.toString()??""} ${"Classes".tr}",
                                    genders: data?.childGender.toString() ?? "",
                                    coach: "${data?.instructorGender.toString()}",
                                    age: data?.age.toString() ?? "",
                                    rating: data?.ratingAvg.toString() ?? "",
                                    totalStar: data?.ratingAvg.toInt() ?? 0,
                                    category: data?.tags.isNotEmpty == true ? data?.tags[0].toString() ?? "" : "",
                                    bookings: "${"Bookings".tr} ${data?.bookings.toString()??""}",
                                    title: data?.name.toString() ?? "",
                                    instituteName: data?.productProvider.toString() ?? "",
                                    houseName: data?.city.toString() ?? "",
                                    location: data?.serviceLocation.toString() ?? "",
                                    logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                                    finalPrice: data?.price.toString() ?? "",
                                    mainPrice: data?.regularPrice.toString() ?? "",
                                    supportLanguage: data?.language.toString() ?? "",
                                  ),
                                );
                              }),
                        ),
                      )),
                      SizedBox(height: 30.h)
                    ],
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}