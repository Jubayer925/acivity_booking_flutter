import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/features/filter/controller/filter_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../home/controller/search_product_controller.dart';
import '../../../home/data/model/home_model.dart';
import '../../../home/view/screen/search_screen.dart';
import '../widget/currency_text_field.dart';

class PopFilter extends StatelessWidget {
  final VoidCallback? onSubmit;
  static const routeName = '/popFilter';

  PopFilter({super.key, this.onSubmit});

  final FilterController controller = Get.find<FilterController>();
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final List<AvailableCity> categories =
        homeController.homeModel.value?.categories ?? [];
    final List<AvailableCity> cities =
        homeController.homeModel.value?.availableCities ?? [];
    final List<String> subscriptions = ["Hourly", "Daily", "Weekly", "Monthly", "One Time"];
    final SearchProductController searchProductController = Get.find<SearchProductController>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 27.h),

            /// ================= HEADER =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: SvgPicture.asset(
                      AppImages.arrowBack,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    "Back".tr,
                    style: AppTextStyle.regularBlack12().copyWith(
                      color: const Color(0xff071431),
                      fontSize: 20.sp,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      controller.reset();
                    },
                    child: Text(
                      "Reset".tr,
                      style: AppTextStyle.regularBlack12().copyWith(
                        color: const Color(0xff071431),
                        fontSize: 20.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            /// ================= BODY =================
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ================= SELECTED ITEMS HIGHLIGHT =================
                      SizedBox(
                        height: 30.h,
                        width: double.infinity,
                        child: Obx(() {
                          final items = [
                            if (controller.selectedCategory.value.isNotEmpty)
                              controller.selectedCategory.value,
                            if (controller.selectedCity.value.isNotEmpty)
                              controller.selectedCity.value,
                            if (controller.selectedGender.value.isNotEmpty)
                              controller.selectedGender.value,
                            if (controller.selectedInstructorGender.value.isNotEmpty)
                              controller.selectedInstructorGender.value,
                            if (controller.selectedSubscription.value.isNotEmpty)
                              controller.selectedSubscription.value,
                          ];

                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return Container(
                                margin: EdgeInsets.only(right: 8.w),
                                height: 24.h,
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
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item,
                                          style: AppTextStyle.regularBlack12()
                                              .copyWith(
                                            color: const Color(0xffF06A51),
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                        SizedBox(width: 4.w),
                                        GestureDetector(
                                          onTap: () {
                                            /// REMOVE ITEM
                                            if (item == controller.selectedCategory.value) {
                                              controller.selectedCategory.value = "";
                                              controller.selectedCategoryId.value = "";
                                            } else if (item == controller.selectedCity.value) {
                                              controller.selectedCity.value = "";
                                              controller.selectedCityId.value = "";
                                            } else if (item == controller.selectedGender.value) {
                                              controller.selectedGender.value = "";
                                            } else if (item ==
                                                controller.selectedInstructorGender.value) {
                                              controller.selectedInstructorGender.value = "";
                                            } else if (item ==
                                                controller.selectedSubscription.value) {
                                              controller.selectedSubscription.value = "";
                                            }
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.gradientCross,
                                            height: 18.h,
                                            width: 18.w,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      ),
                      SizedBox(height: 32.h),

                      /// ================= CATEGORY =================
                      Text(
                        "Categories".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Obx(() => buildDropdown(
                        hint: "Select Category".tr,
                        value: controller.selectedCategory.value.isEmpty
                            ? null
                            : controller.selectedCategory.value,
                        items: categories.map((c) => c.name ?? "").toList(),
                        onChanged: (value) {
                          if (value != null) {
                            final String selectedName = value;
                            controller.selectedCategory.value = selectedName;
                            // Find and store the ID (handle integer ID)
                            final selectedCategory = categories.firstWhere(
                                  (c) => c.name == selectedName,
                              orElse: () => AvailableCity(id: 0, name: ""),
                            );
                            controller.selectedCategoryId.value = selectedCategory.id.toString() ;
                          }
                        },
                      )),
                      SizedBox(height: 16.h),

                      /// ================= CITY =================
                      Text(
                        "City".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Obx(() => buildDropdown(
                        hint: "Select City".tr,
                        value: controller.selectedCity.value.isEmpty
                            ? null
                            : controller.selectedCity.value,
                        items: cities.map((c) => c.name ?? "").toList(),
                        onChanged: (value) {
                          if (value != null) {
                            final String selectedName = value;
                            controller.selectedCity.value = selectedName;
                            // Find and store the ID (handle integer ID)
                            final selectedCity = cities.firstWhere(
                                  (c) => c.name == selectedName,
                              orElse: () => AvailableCity(id: 0, name: ""),
                            );
                            controller.selectedCityId.value = selectedCity.id.toString() ;
                          }
                        },
                      )),
                      SizedBox(height: 16.h),

                      /// ================= GENDER =================
                      Text(
                        "Gender".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          genderOptionCustom(
                            value: "Male",
                            label: "Male".tr,
                            selectedValue: controller.selectedGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Female",
                            label: "Female".tr,
                            selectedValue: controller.selectedGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Both",
                            label: "Both Male & Female".tr,
                            selectedValue: controller.selectedGender,
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      /// ================= SUBSCRIPTION =================
                      Text(
                        "Subscription Type".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Obx(() => buildDropdown(
                        hint: "Select Subscription".tr,
                        value: controller.selectedSubscription.value.isEmpty
                            ? null
                            : controller.selectedSubscription.value,
                        items: subscriptions,
                        onChanged: (value) {
                          if (value != null) {
                            final String selectedValue = value;
                            controller.selectedSubscription.value = selectedValue;
                          }
                        },
                      )),
                      SizedBox(height: 24.h),

                      /// ================= PRICE RANGE =================
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.moneyIcon,
                            height: 24.h,
                            width: 24.w,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "Price Range".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                              color: const Color(0xff4F586D),
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Expanded(
                            child: CurrencyTextField(
                              controller: controller.priceMinController,
                              currencyLabel: "SAR",
                              hint: "0.00",
                            ),
                          ),
                          SizedBox(width: 30.w),
                          Expanded(
                            child: CurrencyTextField(
                              controller: controller.priceMaxController,
                              currencyLabel: "SAR",
                              hint: "2,500.00",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Image.asset(
                        AppImages.horizonLine,
                        height: 14.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 24.h),

                      /// ================= AGE RANGE =================
                      Text(
                        "Age Range".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Expanded(
                            child: CurrencyTextField(
                              controller: controller.ageMinController,
                              currencyLabel: "Min".tr,
                              hint: "0",
                            ),
                          ),
                          SizedBox(width: 30.w),
                          Expanded(
                            child: CurrencyTextField(
                              controller: controller.ageMaxController,
                              currencyLabel: "Max".tr,
                              hint: "0",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Image.asset(
                        AppImages.horizonLine,
                        height: 14.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 24.h),

                      /// ================= INSTRUCTOR GENDER =================
                      Text(
                        "Instructor Gender".tr,
                        style: AppTextStyle.regularBlack12().copyWith(
                          color: const Color(0xff4F586D),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          genderOptionCustom(
                            value: "Male",
                            label: "Male".tr,
                            selectedValue: controller.selectedInstructorGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Female",
                            label: "Female".tr,
                            selectedValue: controller.selectedInstructorGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Both",
                            label: "Both Male & Female".tr,
                            selectedValue: controller.selectedInstructorGender,
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      /// ================= SPECIAL NEED SWITCH =================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Special Needs".tr,
                            style: AppTextStyle.regularBlack12().copyWith(
                              color: const Color(0xff4F586D),
                              fontSize: 14.sp,
                            ),
                          ),
                          Obx(
                                () => GestureDetector(
                              onTap: () {
                                controller.specialNeed.value =
                                !controller.specialNeed.value;
                              },
                              child: SvgPicture.asset(
                                controller.specialNeed.value
                                    ? AppImages.switchOn
                                    : AppImages.switchOff,
                                height: 24.h,
                                width: 46.w,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),

                      CustomElevatedButton(
                        text: "Show Results".tr,
                        onPressed: () async {
                          if(kDebugMode) {
                            print("======= FILTER VALUES =======");
                            print("Selected Category Name: ${controller.selectedCategory.value}");
                            print("Selected Category ID: ${controller.selectedCategoryId.value}");
                            print("Selected City Name: ${controller.selectedCity.value}");
                            print("Selected City ID: ${controller.selectedCityId.value}");
                            print("Selected Gender: ${controller.selectedGender.value}");
                            print("Selected Instructor Gender: ${controller.selectedInstructorGender.value}");
                            print("Selected Subscription: ${controller.selectedSubscription.value}");
                            print("Special Need: ${controller.specialNeed.value}");
                            print("Price Min: ${controller.priceMinController.text}");
                            print("Price Max: ${controller.priceMaxController.text}");
                            print("Age Min: ${controller.ageMinController.text}");
                            print("Age Max: ${controller.ageMaxController.text}");
                            print("=============================");

                            searchProductController.getSearchProduct(
                              searchProductController.searchController.value.text.toString(),
                              controller.selectedCategoryId.value.toString(),
                              controller.selectedCityId.value.toString(),
                              controller.priceMinController.value.text.toString(),
                              controller.priceMaxController.value.text.toString(),
                              controller.selectedGender.value.toString(),
                              controller.selectedInstructorGender.value.toString(),
                              controller.ageMinController.value.text.toString(),
                              controller.ageMaxController.value.text.toString(),
                              controller.specialNeed.value.toString(),
                              controller.selectedSubscription.value.toString() == "Hourly"? "hourly" :
                              controller.selectedSubscription.value.toString() == "Daily"? "daily" :
                              controller.selectedSubscription.value.toString() == "Weekly"? "weekly" :
                              controller.selectedSubscription.value.toString() == "Monthly"? "monthly" :
                              controller.selectedSubscription.value.toString() == "One Time"? "one_time" : "",
                                homeController.userId.value.toString()
                            );
                            Get.offNamedUntil(
                              SearchScreen.routeName,
                                  (route) => route.settings.name == SearchScreen.routeName,
                              arguments: {'refresh': true},
                            );
                          }
                        },
                        radius: 16.0,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= DROPDOWN BUILDER =================
  Widget buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xff6B7280)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          dropdownColor: Colors.white,
          hint: Text(
            hint,
            style: AppTextStyle.regularBlack12().copyWith(
              color: const Color(0xff9CA3AF),
              fontSize: 14.sp,
            ),
          ),
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.regularBlack12().copyWith(
                  color: const Color(0xff6B7280),
                  fontSize: 14.sp,
                ),
              ),
            ),
          )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  /// ================= CUSTOM GENDER OPTION =================
  Widget genderOptionCustom({
    required String value,
    required String label,
    required RxString selectedValue,
  }) {
    return Obx(() {
      final bool isSelected = selectedValue.value == value;
      return GestureDetector(
        onTap: () => selectedValue.value = value,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              isSelected ? AppImages.selectFill : AppImages.selectCircle,
              height: 24.h,
              width: 24.w,
            ),
            SizedBox(width: 10.w),
            Text(
              label,
              style: AppTextStyle.regularBlack12().copyWith(
                color: const Color(0xff252C32),
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      );
    });
  }
}