import 'package:fahader1/features/home/data/model/category_data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../data/repository/home_repo.dart';
import 'dart:developer';

class ExploreByCategoryController extends GetxController {
  final DioClient dioClient;
  final HomeRepo homeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ExploreByCategoryController({
    required this.dioClient,
    required this.homeRepo,
    required this.sharedPreferencesClass,
  });

  ///----- id and name of cat
  var selectedId = "".obs;
  var selectedName = "".obs;

  var selectedType = "withPhoto".obs;
  var selectedInd = 0.obs;
  var isLoading = false.obs;
  var categoryDataModel = Rxn<CategoryDataModel>();
  var searchController = TextEditingController().obs;

  void toggleType(String type) {
    selectedType.value = type;
  }

  /// ================= get category data API =================
  Future<void> getCategoryWiseData(
      String id,
      String key,
      String cityId,
      String priceMin,
      String priceMax,
      String gender,
      String instructorGender,
      String ageMin,
      String ageMax,
      String acceptsSpecialNeeds,
      String subscriptionType,
      String userId
      ) async {

    /// ✅ Prevent double call / rebuild
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      ApiResponse apiResponse = await homeRepo.getCatData(
        id,
        key,
        cityId,
        priceMin,
        priceMax,
        gender,
        instructorGender,
        ageMin,
        ageMax,
        acceptsSpecialNeeds,
        subscriptionType,
        userId
      );

      /// ✅ Log full response
      log("===================== Get category data Response: ${apiResponse.response?.data}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        categoryDataModel.value = CategoryDataModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      log("❌ Error: $e");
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
