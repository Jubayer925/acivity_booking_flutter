import 'package:fahader1/common/button/custom_elevated_button.dart';
import 'package:fahader1/features/filter/controller/filter_controller.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../filter/view/widget/currency_text_field.dart';
import '../../../home/data/model/home_model.dart';
import '../../controller/partner_controller.dart';

class PartnerFilter extends StatelessWidget {
  final String id;
  static const routeName = '/partnerFilter';

  PartnerFilter({super.key, required this.id});

  final FilterController controller = Get.find<FilterController>();
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final List<AvailableCity> categories =
        homeController.homeModel.value?.categories ?? [];
    final List<AvailableCity> cities =
        homeController.homeModel.value?.availableCities ?? [];
    final List<String> subscriptions = [
      "Hourly".tr,
      "Daily".tr,
      "Weekly".tr,
      "Monthly".tr,
      "One Time".tr
    ];

    final PartnerController partnerController =
    Get.find<PartnerController>();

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
                        items:
                        categories.map((c) => c.name ?? "").toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.selectedCategory.value = value;
                            final selectedCategory =
                            categories.firstWhere(
                                  (c) => c.name == value,
                              orElse: () =>
                                  AvailableCity(id: 0, name: ""),
                            );
                            controller.selectedCategoryId.value =
                                selectedCategory.id.toString();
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
                            controller.selectedCity.value = value;
                            final selectedCity = cities.firstWhere(
                                  (c) => c.name == value,
                              orElse: () =>
                                  AvailableCity(id: 0, name: ""),
                            );
                            controller.selectedCityId.value =
                                selectedCity.id.toString();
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
                            controller.selectedSubscription.value = value;
                          }
                        },
                      )),
                      SizedBox(height: 24.h),

                      /// ================= PRICE RANGE =================
                      Text(
                        "Price Range".tr,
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
                              controller: controller.priceMinController,
                              currencyLabel: "SAR".tr,
                              hint: "0.00".tr,
                            ),
                          ),
                          SizedBox(width: 30.w),
                          Expanded(
                            child: CurrencyTextField(
                              controller: controller.priceMaxController,
                              currencyLabel: "SAR".tr,
                              hint: "2,500.00".tr,
                            ),
                          ),
                        ],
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
                            selectedValue:
                            controller.selectedInstructorGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Female",
                            label: "Female".tr,
                            selectedValue:
                            controller.selectedInstructorGender,
                          ),
                          SizedBox(width: 10.w),
                          genderOptionCustom(
                            value: "Both",
                            label: "Both Male & Female".tr,
                            selectedValue:
                            controller.selectedInstructorGender,
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      /// ================= SPECIAL NEED =================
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
                        onPressed: () {
                          partnerController.getExploreBySnippetData(
                            id,
                            partnerController
                                .searchController.value.text,
                            controller.selectedCategoryId.value,
                            controller.selectedCityId.value,
                            controller.priceMinController.text,
                            controller.priceMaxController.text,
                            controller.selectedGender.value,
                            controller.selectedInstructorGender.value,
                            controller.ageMinController.text,
                            controller.ageMaxController.text,
                            controller.specialNeed.value.toString(),
                            controller.selectedSubscription.value,
                            homeController.userId.value.toString()
                          );
                          Get.back();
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
