import 'package:fahader1/features/profile/data/model/child_profile_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../data/repository/child_repository.dart';

class ChildProfileController extends GetxController {

  final DioClient dioClient;
  final ChildRepo childRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ChildProfileController({
    required this.dioClient,
    required this.childRepo,
    required this.sharedPreferencesClass,
  });

  var selectedActivityCat = "All".obs;
  var isLoading = false.obs;
  var requiredIdForChildProfile = "0".obs;
  ChildProfileModel? childProfileModel;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void toggleActivity(String activity) {
    selectedActivityCat.value = activity;
  }

  // Getter for filtered activities based on selected category
  List<Activity> get filteredActivities {
    if (childProfileModel?.activities == null) return [];

    switch (selectedActivityCat.value.toLowerCase()) {
      case "current":
        return childProfileModel!.activities!
            .where((activity) => (activity.bookingType?.toLowerCase() ?? "") == "current")
            .toList();
      case "upcoming":
        return childProfileModel!.activities!
            .where((activity) => (activity.bookingType?.toLowerCase() ?? "") == "upcoming")
            .toList();
      case "past":
        return childProfileModel!.activities!
            .where((activity) => (activity.bookingType?.toLowerCase() ?? "") == "past")
            .toList();
      default: // "All"
        return childProfileModel!.activities!;
    }
  }

  /// ================= get child profile API =================
  Future<void> getChildProfileData(String id) async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await childRepo.getChildProfile(id);
      debugPrint("===================== Get All Child Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        childProfileModel = ChildProfileModel.fromJson(apiResponse.response!.data);
        update(); // Call update to refresh UI with filtered data
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }


  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403) {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }

}