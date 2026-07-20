import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/common/widgets/cutstom_text_field2.dart';
import 'package:fahader1/features/favorite/controller/favourite_controller.dart';
import 'package:fahader1/features/filter/view/screen/filter_screen.dart';
import 'package:fahader1/features/home/controller/explore_city_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/controller/partner_controller.dart';
import 'package:fahader1/features/home/controller/search_product_controller.dart';
import 'package:fahader1/features/home/view/screen/anan_choice_screen.dart';
import 'package:fahader1/features/home/view/screen/explore_by_categories_screen.dart';
import 'package:fahader1/features/home/view/screen/explore_by_city.dart';
import 'package:fahader1/features/home/view/screen/search_screen.dart';
import 'package:fahader1/features/home/view/screen/single_partner_screen.dart';
import 'package:fahader1/features/home/view/widget/explore_city_card.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/skeleton.dart';
import '../../../favorite/view/widget/with_photo_activity_card.dart';
import '../../../view_details/controller/details_controller.dart';
import '../../../view_details/view/screen/view_details_screen.dart';
import '../../controller/explore_by_category_controller.dart';
import '../widget/cat_grid_card.dart';
import '../widget/home_app_bar.dart';
import '../widget/partner_card.dart';
import 'package:carousel_slider/carousel_slider.dart';


class HomeScreen extends StatelessWidget {
  static const routeName = '/home';
   HomeScreen({super.key});

  final HomeController controller = Get.find<HomeController>();
  final PartnerController partnerController = Get.find<PartnerController>();
  final FavouriteController favouriteController = Get.find<FavouriteController>();
  final ExploreByCategoryController exploreByCategoryController = Get.find<ExploreByCategoryController>();
  final ExploreByCityController exploreByCityController = Get.find<ExploreByCityController>();
  //final SearchProductController searchProductController = Get.find<SearchProductController>();
  final TextEditingController searchItemController = TextEditingController();




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0),
        child: Obx( () {

          return controller.isHomeLoading.value == true ? FullScreenSkeleton() :
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 16.h,),
                  controller.userType.value == "guest" ? SizedBox(child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 20.w,),
                      Image.asset(
                        AppImages.splashLogo,
                        height: 38.h,
                        width: 116.w,
                      ),
                    ],
                  ),) : HomeAppBar(homeController: controller,),
                SizedBox(height: 24.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      /// ============= search =============
                      Expanded(
                        child: CustomTextField(
                          leftIcon: SvgPicture.asset(AppImages.searchIcon, height: 24.h, width: 24.w,),
                          hintText: "Search".tr,
                          onSubmitted: (value) {
                            if(value.isEmpty) return;
                            final SearchProductController searchProductController = Get.find<SearchProductController>();
                            searchProductController.searchController.value.text = value.toString();
                            print(value.toString());
                            Get.toNamed(SearchScreen.routeName);
                            //searchProductController.getSearchProduct(value.toString(), "", "", "", "", "", "", "", "", "", "",);
                            searchItemController.text = "";
                          },
                          height: 48.h,
                          controller: searchItemController,
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffD1D5DB),
                          radius: 12.0,
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(FilterScreen.routeName);
                        },
                          child: SvgPicture.asset(AppImages.filterLogo, height: 48.h, width: 48.w,))
                    ],
                  ),
                ),
                SizedBox(height: 20.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    height: 180.h,
                    width: double.infinity,
                    child: CarouselSlider.builder(
                        itemCount: controller.homeModel.value?.banners?.length ?? 0,
                        itemBuilder: (context, index, realIndex) {
                          final item = controller.homeModel.value?.banners?[index];

                          return Padding(
                            padding: const EdgeInsets.only(right:  0),
                            child: GestureDetector(
                              onTap: () async {
                                // final rawUrl = item?.redirectUrl;
                                //
                                // // 1️⃣ ignore false / null
                                // if (rawUrl == null || rawUrl.isEmpty) {
                                //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Could not redirect")));
                                //   return;
                                // }
                                //
                                // final uri = Uri.tryParse(rawUrl);
                                // if (uri == null) return;
                                //
                                // await launchUrl(
                                //   uri,
                                //   mode: LaunchMode.externalApplication,
                                // );
                                final redirectUrl = item?.redirectUrl.toString() ?? "";
                                final parts = redirectUrl.split('/');
                                final id = parts.isNotEmpty ? parts.last : null;
                                if (kDebugMode) {
                                  print("id is ============ : $id");
                                }

                                if (redirectUrl.contains("service_provider")) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SinglePartnerScreen(
                                        partnerId:  id.toString(),
                                      ),
                                    ),
                                  );
                                  if (kDebugMode) {
                                    print("This is a service provider: $redirectUrl");
                                  }
                                } else if (redirectUrl.contains("service")) {
                                  Get.toNamed(ViewDetailsScreen.routeName);
                                  final DetailsController detailsController = Get.find<DetailsController>();
                                  detailsController.selectedItemCount.value = 1;
                                  detailsController.getServiceDetailsData(id.toString(),controller.userId.value.toString());
                                  if (kDebugMode) {
                                    print("This is a service: $redirectUrl");
                                  }
                                }
                              },

                              child: CustomNetworkImage(
                                imageUrl: "${AppConstants.imageBase}${item?.imageUrl.toString() ?? ""}",
                                height: 180.h,
                                width: MediaQuery.of(context).size.width - 40,
                                borderRadius: 24.0,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                          autoPlay: true,
                          height: 170.h,
                          enlargeCenterPage: false,
                          viewportFraction: 1,
                          autoPlayInterval: const Duration(seconds: 3),
                          autoPlayAnimationDuration: const Duration(milliseconds: 800),
                          // Add these options for better UX
                          enableInfiniteScroll: true,
                          initialPage: 0,
                          pauseAutoPlayOnTouch: true,
                          scrollDirection: Axis.horizontal,
                        )
                    ),
                  ),
                ),

                // ExploreCard(
                //   title: "Summer fun Awaits!",
                //   description: "Discover exciting camping & actives for an unforgettable summer",
                //   onExplore: () {},
                // ),
                SizedBox(height: 20.h,),
                ViewAllRow(title: "Explore by Categories".tr, onViewAll: () async {
                  controller.selectedCategoryId.value = controller.homeModel.value?.categories?[0].id.toString() ?? "";
                  controller.selectedCatName.value = controller.homeModel.value?.categories?[0].name.toString() ?? "";
                  print("Selected cat id is ====== : ${controller.selectedCategoryId.value}");
                  print("Selected cat name is ====== : ${controller.selectedCatName.value}");
                   //exploreByCategoryController.getCategoryWiseData(controller.selectedCategoryId.value.toString());


                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExploreByCategoriesScreen(
                        id:controller.selectedCategoryId.value,
                        name: controller.selectedCatName.value,

                      ),
                    ),
                  );

                  // Navigator.pushNamed(
                  //   context,
                  //   ExploreByCategoriesScreen.routeName,
                  //   arguments: {
                  //     "categoryId": controller.selectedCategoryId.value,
                  //     "categoryName":controller.selectedCatName.value,
                  //   },
                  // );
                  // Get.toNamed(ExploreByCategoriesScreen.routeName);

                },),
                SizedBox(height: 20.h,),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16.w,
                      mainAxisSpacing: 16.h,
                      childAspectRatio: 1,
                    ),
                    itemCount: controller.homeModel.value?.categories?.length??0,
                    itemBuilder: (context, index) {

                      final item = controller.homeModel.value?.categories?[index];

                      return CategoryGridContainer(
                        title: item?.name.toString() ?? "",
                        logo: "${AppConstants.imageBase}${item?.imageUrl.toString() ?? ""}",
                         bgColor: Colors.transparent, //Color(int.parse('0xFF${item!.colorCode}',),),
                        onTap: () {

                          controller.selectedCategoryId.value = item?.id.toString() ?? "";
                          controller.selectedCatName.value = item?.name.toString() ?? "";
                          print("Selected cat id is ====== : ${controller.selectedCategoryId.value}");
                          print("Selected cat name is ====== : ${controller.selectedCatName.value}");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExploreByCategoriesScreen(
                                id:controller.selectedCategoryId.value,
                                name: controller.selectedCatName.value,

                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 20.h,),
                ViewAllRow(title: "Anan’s Partners".tr, onViewAll: () {},),
                SizedBox(height: 12.h,),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(height: 100.h, width: double.infinity,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.zero,
                      itemCount: controller.homeModel.value?.serviceProviders?.length??0,
                      itemBuilder: (context, index) {

                        final item = controller.homeModel.value?.serviceProviders?[index];

                        return GestureDetector(
                          onTap: () {
                            partnerController.partnerId.value = item?.id.toString() ?? "";
                            partnerController.imageLink.value = "${AppConstants.imageBase}${item?.imageUrl.toString() ?? ""}";
                            partnerController.partnerName.value = item?.name.toString() ?? "";
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SinglePartnerScreen(
                                  partnerId:  item?.id.toString()??"",
                                  //partnerName: item?.name.toString() ?? "",
                                  //imageLink: "${AppConstants.imageBase}${item?.imageUrl.toString() ?? ""}",
                                ),
                              ),
                            );
                            if (kDebugMode) {
                              print("partner id is ===================== ${partnerController.partnerId.value}");
                              print("partner image is ===================== ${partnerController.imageLink.value}");
                              print("partner name is ===================== ${partnerController.partnerName.value}");

                            }

                          },
                          child: AnansPartnerCard(
                            txt: item?.name.toString() ?? "",
                            image: "${AppConstants.imageBase}${item?.imageUrl.toString() ?? ""}",
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 20.h,),
                ViewAllRow(title: "Explore by City".tr, onViewAll: () {
                  controller.selectedCityId.value = controller.homeModel.value?.availableCities?[0].id.toString() ?? "";
                  controller.selectedCityName.value = controller.homeModel.value?.availableCities?[0].name.toString() ?? "";
                  print("Selected city id is ====== : ${controller.selectedCityId.value}");
                  print("Selected city name is ====== : ${controller.selectedCityName.value}");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExploreByCityScreen(
                        cityId: controller.selectedCityId.value,
                        cityName: controller.selectedCityName.value,
                      ),
                    ),
                  );
                  },),
                SizedBox(height: 12.h,),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(height: 85.h, width: double.infinity,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.zero,
                      itemCount: controller.homeModel.value?.availableCities?.length??0,
                      itemBuilder: (context, index) {
                        final city = controller.homeModel.value?.availableCities?[index];

                        return ExploreCityCard(
                          txt: city?.name.toString() ?? "",
                          image: "${AppConstants.imageBase}${city?.imageUrl.toString() ?? ""}",
                          onTap: () {
                            controller.selectedCityId.value = city?.id.toString() ?? "";
                            controller.selectedCityName.value = city?.name.toString() ?? "";
                            print("Selected city id is ====== : ${controller.selectedCityId.value}");
                            print("Selected city name is ====== : ${controller.selectedCityName.value}");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ExploreByCityScreen(
                                  cityId: controller.selectedCityId.value,
                                  cityName: controller.selectedCityName.value,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 20.h,),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: controller.homeModel.value?.serviceSnippets?.length??0,
                  // itemBuilder: (context, index) {
                  //
                  //   final item = controller.homeModel.value?.serviceSnippets?[index];
                  //
                  //
                  //   return Column(
                  //     children: [
                  //       ViewAllRow(title: item?.name.toString() ?? "", onViewAll: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (_) => AnanChoiceScreen(
                  //               id: item?.id.toString()??"",
                  //             ),
                  //           ),
                  //         );
                  //         controller.selectedServiceSnippetIndex.value = index;
                  //         if(kDebugMode) {
                  //           print("Selected service snippet indx is ====== : ${controller.selectedServiceSnippetIndex.value}");
                  //           print("Selected service snippet id is ====== : ${controller.selectedSnippetId.value}");
                  //         }
                  //
                  //         },),
                  //       SizedBox(height: 12.h,),
                  //       SizedBox(
                  //         height: 580.h,
                  //         width: double.infinity,
                  //         child: CarouselSlider.builder(
                  //           itemCount: item?.products?.length??0,
                  //           itemBuilder: (context, index, realIndex) {
                  //
                  //             final data = item?.products?[index];
                  //             return WithPhotoActivityCard(
                  //               id: data?.id?.toString() ??"",
                  //               onLoveTap: () {
                  //                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Adding to favourite ...")));
                  //                 favouriteController.addFavInfo(activityId: data?.id.toString()?? "");
                  //               },
                  //               onShareTap: () {},
                  //               mainImage: "${AppConstants.imageBase}${data?.imageUrl?.toString()?? ""}",
                  //               time: "${data?.serviceHourDuration.toString()} Hours",
                  //               calender: data?.pricingType?.toString() ?? "",
                  //               classes: "${data?.numberOfClass.toString()??""} Classes",
                  //               genders: data?.childGender?.name.toString()??"",
                  //               coach: data?.instructorGender?.name.toString() ??"",
                  //               age: data?.age?.toString() ??"",
                  //               rating: data?.ratingAvg?.toString() ?? "",
                  //               totalStar: data?.ratingAvg?.toInt() ?? 0,
                  //               category: data?.tags?[0].toString() ?? "",
                  //               bookings: "Bookings ${data?.bookings?.toString()??""}",
                  //               title: data?.name.toString() ?? "",
                  //               instituteName: data?.productProvider?.toString()?? "",
                  //               houseName: data?.city?.toString() ?? "",
                  //               location: data?.serviceLocation?.toString()??"",
                  //               logo: "${AppConstants.imageBase}${data?.serviceProviderIcon.toString()}",
                  //               finalPrice: data?.price?.toString()?? "",
                  //               mainPrice: data?.regularPrice?.toString() ??"",
                  //               supportLanguage: data?.language?.toString()?? "",
                  //               offer: data?.offer?.toString()??"",
                  //             );
                  //           },
                  //           options: CarouselOptions(
                  //             autoPlay: false,
                  //             height: 670.h,
                  //             enlargeCenterPage: true,
                  //             viewportFraction: 0.8,
                  //           ),
                  //         ),
                  //       ),
                  //       SizedBox(height: 20.h,),
                  //     ],
                  //   );
                  // },

                  itemBuilder: (context, index) {
                    final item = controller.homeModel.value?.serviceSnippets?[index];

                    // 🔴 ADD THIS CHECK
                    if (item?.products == null || item!.products!.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      children: [
                        ViewAllRow(
                          title: item.name.toString(),
                          onViewAll: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AnanChoiceScreen(
                                  id: item.id.toString(),
                                ),
                              ),
                            );
                            controller.selectedServiceSnippetIndex.value = index;
                            if (kDebugMode) {
                              print("Selected service snippet indx is ====== : ${controller.selectedServiceSnippetIndex.value}");
                              print("Selected service snippet id is ====== : ${controller.selectedSnippetId.value}");
                            }
                          },
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 580.h,
                          width: double.infinity,
                          child: CarouselSlider.builder(
                            itemCount: item.products!.length,
                            itemBuilder: (context, index, realIndex) {
                              final data = item.products![index];
                              return WithPhotoActivityCard(
                                id: data.id.toString(),
                                onLoveTap: () {
                                  // ScaffoldMessenger.of(context).showSnackBar(
                                  //   const SnackBar(content: Text("Adding to favourite ...")),
                                  // );
                                  // favouriteController.addFavInfo(activityId: data.id.toString());
                                },
                                onShareTap: () {},
                                mainImage: "${AppConstants.imageBase}${data.imageUrl}",
                                time: "${data.serviceHourDuration.toString()} ${"Hours".tr}",
                                calender: data.pricingType?.toString() ?? "",
                                classes: "${data.numberOfClass.toString()??""} ${"Classes".tr}",
                                genders: data.childGender?.name ?? "",
                                coach: data.instructorGender?.name ?? "",
                                age: data.age.toString(),
                                rating: data.ratingAvg.toString(),
                                totalStar: data.ratingAvg?.toInt() ?? 0,
                                category: data.tags?.isNotEmpty == true ? data.tags![0] : "",
                                bookings: "${"Bookings".tr} ${data.bookings?.toString()??""}",
                                title: data.name.toString(),
                                instituteName: data.productProvider.toString(),
                                houseName: data.city.toString(),
                                location: data.serviceLocation.toString(),
                                logo: "${AppConstants.imageBase}${data.serviceProviderIcon}",
                                finalPrice: data.price.toString(),
                                mainPrice: data.regularPrice.toString(),
                                supportLanguage: data.language.toString(),
                                offer: data.offer.toString(),
                                isFav: data.isFavorite??false,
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
                        SizedBox(height: 20.h),
                      ],
                    );
                  },



                ),

                SizedBox(height: 20.h,),

              ],
            ),
          );

        })
      )),
    );
  }
}

