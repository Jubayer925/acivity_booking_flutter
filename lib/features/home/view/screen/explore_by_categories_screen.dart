import 'package:carousel_slider/carousel_slider.dart';
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/home/controller/explore_by_category_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/view/widget/cat_filter.dart';
import 'package:fahader1/features/home/view/widget/category_item.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/foundation.dart';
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

class ExploreByCategoriesScreen extends StatefulWidget {
  final dynamic id;
  final String name;
  static const routeName = '/exploreByCategories';

  const ExploreByCategoriesScreen({super.key, required this.id, required this.name});

  @override
  State<ExploreByCategoriesScreen> createState() => _ExploreByCategoriesScreenState();
}

class _ExploreByCategoriesScreenState extends State<ExploreByCategoriesScreen> {
  final HomeController homeController = Get.find<HomeController>();
  final FilterController filterController = Get.find<FilterController>();
  final ExploreByCategoryController controller = Get.find<ExploreByCategoryController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();

  @override
  void initState() {
    super.initState();

    /// ✅ Delay API call to first frame to prevent context issues
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getCategoryWiseData(widget.id, "", "", "", "", "", "", "", "", "", "",homeController.userId.value.toString());
    });

    if (kDebugMode) {
      print("============================= selected id : ${widget.id}");
      print("============================= selected name : ${widget.name}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              title: "Explore by Categories".tr,
              customOnBack: () { Get.toNamed(UserBottomNavScreen.routeName); },
            ),
            SizedBox(height: 4.h),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const FullScreenSkeleton();
                }

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                leftIcon: SvgPicture.asset(AppImages.searchIcon, height: 24.h, width: 24.w),
                                hintText: "Search".tr,
                                controller: controller.searchController.value,
                                height: 48.h,
                                fieldColor: Colors.transparent,
                                borderColor: const Color(0xffD1D5DB),
                                radius: 12.0,
                                onSubmitted: (value) {
                                  controller.getCategoryWiseData(
                                    homeController.selectedCategoryId.value.toString(),
                                    controller.searchController.value.text,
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
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () { Get.toNamed(CatFilter.routeName); },
                              child: SvgPicture.asset(AppImages.filterLogo, height: 48.h, width: 48.w),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      SizedBox(
                        height: 50.h,
                        width: double.infinity,
                        child: ListView.builder(
                          itemCount: homeController.homeModel.value?.categories?.length ?? 0,
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(left: 20),
                          itemBuilder: (context, index) {
                            final item = homeController.homeModel.value?.categories?[index];

                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Obx(() {
                                bool isSelected = item?.id?.toString() == homeController.selectedCategoryId.value;
                                return GestureDetector(
                                  onTap: () {
                                    homeController.selectedCategoryId.value = item?.id?.toString() ?? "";
                                    homeController.selectedCatName.value = item?.name?.toString() ?? "";
                                    controller.getCategoryWiseData(
                                      homeController.selectedCategoryId.value.toString(),
                                      controller.searchController.value.text.toString(),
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
                                  child: CategoryItem(
                                    isSelected: isSelected,
                                    title: item?.name?.toString() ?? "",
                                    iconPath: "${AppConstants.imageBase}${item?.imageUrl?.toString() ?? ""}",
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              "${homeController.selectedCatName.value} (${controller.categoryDataModel.value?.services.length ?? 0})",
                              style: AppTextStyle.semiBoldBlack12().copyWith(
                                color: const Color(0xff000080),
                                fontSize: 20.sp,
                              ),
                            ),
                            const Spacer(),
                            Obx(() => GestureDetector(
                              onTap: () { controller.toggleType("withoutPhoto"); },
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
                              onTap: () { controller.toggleType("withPhoto"); },
                              child: SvgPicture.asset(
                                controller.selectedType.value == "withoutPhoto"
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
                      Obx(() {
                        final services = controller.categoryDataModel.value?.services ?? [];

                        if (controller.selectedType.value == "withPhoto") {
                          return SizedBox(
                            height: 570.h,
                            width: double.infinity,
                            child: CarouselSlider.builder(
                              itemCount: services.length,
                              itemBuilder: (context, index, realIndex) {
                                final data = services[index];
                                return WithPhotoActivityCard(
                                  isFav: data.isFavorite ?? false,
                                  id: data.id?.toString() ?? "",
                                  onLoveTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text("Adding to favourite ..."))
                                    );
                                    favouriteController.addFavInfo(activityId: data.id?.toString() ?? "");
                                  },
                                  onShareTap: () {},
                                  mainImage: "${AppConstants.imageBase}${data.imageUrl?.toString() ?? ""}",
                                  time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                  calender: data.pricingType?.toString() ?? "",
                                  classes: "${data.numberOfClass.toString()} ${"Classes".tr}",
                                  genders: data.childGender?.toString() ?? "",
                                  coach: data.instructorGender?.toString() ?? "",
                                  age: data.age?.toString() ?? "",
                                  rating: data.ratingAvg?.toString() ?? "",
                                  totalStar: data.ratingAvg?.toInt() ?? 0,
                                  category: data.tags[0].toString() ,
                                  bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                  title: data.name?.toString() ?? "",
                                  instituteName: data.serviceProvider?.toString() ?? "",
                                  houseName: data.city?.toString() ?? "",
                                  location: data.serviceLocation?.toString() ?? "",
                                  logo: "${AppConstants.imageBase}${data.serviceProviderIcon?.toString() ?? ""}",
                                  finalPrice: data.price?.toString() ?? "",
                                  mainPrice: data.regularPrice?.toString() ?? "",
                                  supportLanguage: data.language?.toString() ?? "",
                                  offer: data.offer?.toString() ?? "",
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
                        } else {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: services.length,
                              itemBuilder: (context, index) {
                                final data = services[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: WithoutPhotoActivityCard(
                                    isFav: data.isFavorite ?? false,
                                    id: data.id?.toString() ?? "",
                                    onShareTap: () {},
                                    onLoveTap: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text("Adding to favourite ..."))
                                      );
                                      favouriteController.addFavInfo(activityId: data.id?.toString() ?? "");
                                    },
                                    time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                    calender: data.pricingType?.toString() ?? "",
                                    classes: "${data.numberOfClass.toString()} ${"Classes".tr}",
                                    genders: data.childGender?.toString() ?? "",
                                    coach: data.instructorGender?.toString() ?? "",
                                    age: data.age?.toString() ?? "",
                                    rating: data.ratingAvg?.toString() ?? "",
                                    totalStar: data.ratingAvg?.toInt() ?? 0,
                                    category: data.tags[0].toString() ,
                                    bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                    title: data.name?.toString() ?? "",
                                    instituteName: data.serviceProvider?.toString() ?? "",
                                    houseName: data.city?.toString() ?? "",
                                    location: data.serviceLocation?.toString() ?? "",
                                    logo: "${AppConstants.imageBase}${data.serviceProviderIcon?.toString() ?? ""}",
                                    finalPrice: data.price?.toString() ?? "",
                                    mainPrice: data.regularPrice?.toString() ?? "",
                                    supportLanguage: data.language?.toString() ?? "",
                                  ),
                                );
                              },
                            ),
                          );
                        }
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
