import 'dart:async';
import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/features/home/data/model/search_product_model.dart';
import 'package:fahader1/features/home/data/repository/home_repo.dart';
import 'package:fahader1/util/helper/sharepreference_class.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';


class SearchProductController extends GetxController {
  final DioClient dioClient;
  final HomeRepo homeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  SearchProductController({
    required this.dioClient,
    required this.homeRepo,
    required this.sharedPreferencesClass,
  });

  /// loading state
  var isLoading = false.obs;
  var selectedType = "withPhoto".obs;
  var  searchController = TextEditingController().obs;

  void toggleType(String type) {
    selectedType.value = type;
  }

  var searchProductModel = Rxn<SearchProductModel>();



  /// search product api -------------------
  Future<void> getSearchProduct(
      String key,
      String catId,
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
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await homeRepo.searchProductDetails(
          key,
          catId,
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

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        searchProductModel.value =
            SearchProductModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', "Failed to load home user's data");
      debugPrint("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }

  @override
  void onClose() {
    super.onClose();
    debugPrint("=== SearchProductController CLOSED ===");
  }
}