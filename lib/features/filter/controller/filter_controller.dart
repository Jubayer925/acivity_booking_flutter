import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  // UI values
  RxString selectedCity = "".obs;
  RxString selectedCategory = "".obs;
  RxString selectedGender = "".obs;
  RxString selectedInstructorGender = "".obs;
  RxString selectedSubscription = "".obs; // default value fixed
  var specialNeed = false.obs;

  // API values
  RxString selectedSubscriptionApi = "".obs; // default value fixed

  // IDs
  var selectedCityId = "".obs;
  var selectedCategoryId = "".obs;

  final TextEditingController priceMinController = TextEditingController();
  final TextEditingController priceMaxController = TextEditingController();
  final TextEditingController ageMinController = TextEditingController();
  final TextEditingController ageMaxController = TextEditingController();

  /// Subscription mapping (UI → API)
  final Map<String, String> subscriptionMap = {
    "Hourly": "hourly",
    "Daily": "daily",
    "Weekly": "weekly",
    "Monthly": "monthly",
    "One Time": "one_time",
  };

  @override
  void onInit() {
    super.onInit();
    selectedGender.value = "";
    selectedInstructorGender.value = "";
  }

  void reset() {
    selectedCity.value = "";
    selectedCategory.value = "";
    selectedGender.value = "";
    selectedInstructorGender.value = "";
    selectedSubscription.value = "";
    selectedSubscriptionApi.value = "";
    specialNeed.value = false;

    selectedCityId.value = "";
    selectedCategoryId.value = "";

    priceMinController.clear();
    priceMaxController.clear();
    ageMinController.clear();
    ageMaxController.clear();

    update();
  }

  void printFilters() {
    debugPrint("======= FILTER VALUES =======");
    debugPrint("Category Name: ${selectedCategory.value}");
    debugPrint("Category ID: ${selectedCategoryId.value}");
    debugPrint("City Name: ${selectedCity.value}");
    debugPrint("City ID: ${selectedCityId.value}");
    debugPrint("Gender: ${selectedGender.value}");
    debugPrint("Instructor Gender: ${selectedInstructorGender.value}");
    debugPrint("Subscription UI: ${selectedSubscription.value}");
    debugPrint("Subscription API: ${selectedSubscriptionApi.value}");
    debugPrint("Special Need: ${specialNeed.value}");
    debugPrint("Price Min: ${priceMinController.text}");
    debugPrint("Price Max: ${priceMaxController.text}");
    debugPrint("Age Min: ${ageMinController.text}");
    debugPrint("Age Max: ${ageMaxController.text}");
    debugPrint("=============================");
  }
}
