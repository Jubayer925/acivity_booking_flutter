import 'package:fahader1/common/widgets/gradient_text.dart';
import 'package:fahader1/features/checkout/view/screen/checkout_screen.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/util/app_images/app_images.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../../util/text_style/app_text_style.dart';

class HomeAppBar extends StatelessWidget {
  final HomeController homeController;
  HomeAppBar({
    super.key, required this.homeController,
  });

  void _showCityDropdown() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: homeController.homeModel.value?.availableCities?.length ?? 0,
          itemBuilder: (context, index) {
            final city = homeController.homeModel.value!.availableCities?[index];

            return ListTile(
              title: Text(
                city!.name.toString(),
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              onTap: () async {
               // await SharedPreferencesClass.setValue(AppConstants.cityId, city.id?.toString());
                //await SharedPreferencesClass.setValue(AppConstants.cityName, city.name,);
                // await SharedPreferencesClass.setValue(AppConstants.cityName, apiCityName,);
                homeController.demoCity.value = city.name.toString();
                homeController.demoCityId.value = city.id.toString();
                if(kDebugMode) {
                  print("demo city id is ====== : ${homeController.demoCityId.value}");
                  print("demo city name is ====== : ${homeController.demoCity.value}");
                }
                 homeController.getAllHomeData(city.id.toString(), homeController.userId.value.toString());
                //homeController.isHomeLoading.value = true;

                Get.back();
              },
            );
          },
        ),
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    //final CheckOutController checkOutController = Get.find<CheckOutController>();
    //homeController.getUserHomeData();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Image.asset(
            AppImages.splashLogo,
            height: 38.h,
            width: 116.w,
          ),
          const Spacer(),

          /// CITY CONTAINER (tap enabled)
          InkWell(
            onTap: _showCityDropdown,
            borderRadius: BorderRadius.circular(99),
            child: Container(
              height: 24.h,
              width: 91.w,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFF4912E),
                    Color(0xFFEC387D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(99),
              ),
              padding: const EdgeInsets.all(1),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        AppImages.gradientLocation,
                        height: 12.h,
                        width: 12.w,
                      ),
                      Obx(
                        () => Expanded(
                          child: Center(
                            child: CustomGradientText(
                              text: homeController.demoCity.value.toString() == ""? homeController.selectedCity.value.toString() : homeController.demoCity.value.toString() ,
                              wight: FontWeight.w400,
                              size: 12.sp,
                            ),
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        AppImages.languageArrowDown,
                        height: 12.h,
                        width: 14.w,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(width: 4.w),
          GestureDetector(
            child: SvgPicture.asset(
              AppImages.gradientStar,
              height: 20.h,
              width: 20.w,
            ),
          ),
          Obx(() {
            return homeController.isHomeUserDataLoading.value == true
                ? CustomGradientText(
                    text: "0",
                    wight: FontWeight.w500,
                    size: 14.sp,
                  )
                : CustomGradientText(
                    text: homeController.homeUserDataModel.value?.rewardBalance
                            .toString() ??
                        "0",
                    wight: FontWeight.w500,
                    size: 14.sp,
                  );
          }),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: () {
              if (kDebugMode) {
                print(SharedPreferencesClass.getValue(AppConstants.cityId)
                    .toString());
              }
              if (kDebugMode) {
                print(SharedPreferencesClass.getValue(AppConstants.cityName)
                    .toString());
              }
            },
            child: GestureDetector(
              onTap: () {
                Get.toNamed(CheckoutScreen.routeName);
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  SvgPicture.asset(
                    AppImages.gradientCart,
                    height: 30.h,
                    width: 30.w,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFFF4912E),
                      BlendMode.srcIn,
                    ),
                  ),

                  // Cart count badge
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      height: 16.h,
                      width: 16.h,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Obx(() {
                        return homeController.isHomeUserDataLoading.value ==
                                true
                            ? Text(
                                "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : Text(
                                "${homeController.homeUserDataModel.value?.cartCount ?? 0}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewAllRow extends StatelessWidget {
  final VoidCallback onViewAll;
  final String title;
  const ViewAllRow({
    super.key,
    required this.title,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            title,
            style: AppTextStyle.semiBoldBlack12().copyWith(
              color: Color(0xff000080),
              fontSize: 16.sp,
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: onViewAll,
            child: Text(
              "View all".tr,
              style: AppTextStyle.regularBlack12().copyWith(
                color: Color(0xffEC3A79),
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
