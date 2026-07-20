import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/home/controller/explore_city_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/view/widget/category_item.dart';
import 'package:fahader1/features/home/view/widget/city_filter.dart';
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
import '../../../filter/controller/filter_controller.dart';

class ExploreByCityScreen extends StatefulWidget {
  static const routeName = '/exploreByCity';

  final String cityId;
  final String cityName;

  const ExploreByCityScreen({
    super.key,
    required this.cityId,
    required this.cityName,
  });

  @override
  State<ExploreByCityScreen> createState() => _ExploreByCityScreenState();
}

class _ExploreByCityScreenState extends State<ExploreByCityScreen> {
  final ExploreByCityController controller = Get.find<ExploreByCityController>();
  final HomeController homeController = Get.find<HomeController>();
  final FavouriteController favouriteController =
      Get.find<FavouriteController>();
  final FilterController filterController = Get.find<FilterController>();


  @override
  void initState() {
    super.initState();

    // set default selected city
    homeController.selectedCityId.value = widget.cityId;
    homeController.selectedCityName.value = widget.cityName;

    // API call
    controller.getCityWiseData(widget.cityId, "", "", "", "", "", "", "", "", "", "",homeController.userId.value.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: "Explore by City".tr),
            SizedBox(height: 4.h),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return FullScreenSkeleton();
                }

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),

                      /// Search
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
                                controller: controller.searchController.value,
                                onSubmitted: (value) {
                                  controller.getCityWiseData(
                                      homeController.selectedCityId.value,
                                    controller.searchController.value.text.toString(),
                                    filterController.selectedCategoryId.value.toString(),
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
                                fieldColor: Colors.transparent,
                                borderColor: const Color(0xffD1D5DB),
                                radius: 12.0,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(CityFilter.routeName);
                              },
                              child: SvgPicture.asset(
                                AppImages.filterLogo,
                                height: 48.h,
                                width: 48.w,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24.h),

                      /// City tabs
                      SizedBox(
                        height: 50.h,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(left: 20),
                          scrollDirection: Axis.horizontal,
                          itemCount: homeController
                                  .homeModel.value?.availableCities?.length ??
                              0,
                          itemBuilder: (context, index) {
                            final item = homeController
                                .homeModel.value?.availableCities?[index];

                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Obx(() {
                                final isSelected = item?.id.toString() ==
                                    homeController.selectedCityId.value;

                                return GestureDetector(
                                  onTap: () {
                                    homeController.selectedCityId.value =
                                        item?.id.toString() ?? "";
                                    homeController.selectedCityName.value =
                                        item?.name ?? "";

                                    controller.getCityWiseData(
                                      homeController.selectedCityId.value,
                                      controller.searchController.value.text.toString(),
                                      filterController.selectedCategoryId.value.toString(),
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
                                  child: CategoryItem(
                                    isSelected: isSelected,
                                    title: item?.name ?? "",
                                    iconPath:
                                        "${AppConstants.imageBase}${item?.imageUrl ?? ""}",
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 24.h),

                      /// Header
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              "${homeController.selectedCityName.value} "
                              "(${controller.exploreCityModel.value?.services?.length ?? 0})",
                              style: AppTextStyle.semiBoldBlack12().copyWith(
                                color: const Color(0xff000080),
                                fontSize: 20.sp,
                              ),
                            ),
                            const Spacer(),

                            /// toggle
                            Obx(() => GestureDetector(
                                  onTap: () =>
                                      controller.toggleType("withoutPhoto"),
                                  child: SvgPicture.asset(
                                    controller.selectedType.value == "withPhoto"
                                        ? AppImages.withoutPhotoIcon
                                        : AppImages.withoutPhotoFillIcon,
                                    height: 32.h,
                                    width: 32.w,
                                  ),
                                )),
                            SizedBox(width: 8.w),
                            Obx(() => GestureDetector(
                                  onTap: () =>
                                      controller.toggleType("withPhoto"),
                                  child: SvgPicture.asset(
                                    controller.selectedType.value ==
                                            "withoutPhoto"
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

                      /// Content
                      Obx(() {
                        final services =
                            controller.exploreCityModel.value?.services ?? [];

                        if (controller.selectedType.value == "withPhoto") {
                          return SizedBox(
                            height: 570.h,
                            child: CarouselSlider.builder(
                              itemCount: services.length,
                              itemBuilder: (_, index, __) {
                                final data = services[index];

                                return WithPhotoActivityCard(
                                  isFav: data.isFavorite??false,
                                  id: data.id.toString(),
                                  onLoveTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text("Adding to favourite ...")),
                                    );
                                    favouriteController.addFavInfo(
                                      activityId: data.id.toString(),
                                    );
                                  },
                                  onShareTap: () {},
                                  mainImage:
                                      "${AppConstants.imageBase}${data.imageUrl ?? ""}",
                                  time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                  calender: data.pricingType?.toString() ?? "",
                                  classes: "${data.numberOfClass.toString()} ${"Classes".tr}",
                                  genders: data.childGender ?? "",
                                  coach: data.instructorGender ?? "",
                                  age: data.age ?? "",
                                  rating: data.ratingAvg?.toString() ?? "",
                                  totalStar: data.ratingAvg?.toInt() ?? 0,
                                  category: (data.tags != null && data.tags!.isNotEmpty) ? data.tags![0] : "",
                                  bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                  title: data.name ?? "",
                                  instituteName: data.productProvider ?? "",
                                  houseName: data.city ?? "",
                                  location: data.serviceLocation ?? "",
                                  logo:
                                      "${AppConstants.imageBase}${data.serviceProviderIcon ?? ""}",
                                  finalPrice: data.price?.toString() ?? "",
                                  mainPrice:
                                      data.regularPrice?.toString() ?? "",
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
                          );
                        }

                        /// without photo
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: services.length,
                            itemBuilder: (_, index) {
                              final data = services[index];

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: WithoutPhotoActivityCard(
                                  isFav: data.isFavorite??false,
                                  id: data.id.toString(),
                                  onShareTap: () {},
                                  onLoveTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text("Adding to favourite ...")),
                                    );
                                    favouriteController.addFavInfo(
                                      activityId: data.id.toString(),
                                    );
                                  },
                                  time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                  calender: data.pricingType?.toString() ?? "",
                                  classes: "${data.numberOfClass.toString()} ${"Classes".tr}",
                                  genders: data.childGender ?? "",
                                  coach: data.instructorGender ?? "",
                                  age: data.age ?? "",
                                  rating: data.ratingAvg?.toString() ?? "",
                                  totalStar: data.ratingAvg?.toInt() ?? 0,
                                  category: data.tags?[0].toString() ?? "",
                                  bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                  title: data.name ?? "",
                                  instituteName: data.productProvider ?? "",
                                  houseName: data.city ?? "",
                                  location: data.serviceLocation ?? "",
                                  logo:
                                      "${AppConstants.imageBase}${data.serviceProviderIcon ?? ""}",
                                  finalPrice: data.price?.toString() ?? "",
                                  mainPrice:
                                      data.regularPrice?.toString() ?? "",
                                  supportLanguage: data.language ?? "",
                                ),
                              );
                            },
                          ),
                        );
                      }),

                      SizedBox(height: 30.h),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
