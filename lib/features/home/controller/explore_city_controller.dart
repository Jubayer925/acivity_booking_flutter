

import 'package:fahader1/features/home/data/model/explore_city_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../data/repository/home_repo.dart';

class ExploreByCityController extends GetxController {

  final DioClient dioClient;
  final HomeRepo homeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ExploreByCityController({
    required this.dioClient,
    required this.homeRepo,
    required this.sharedPreferencesClass,
  });

  var selectedType = "withPhoto".obs;
  var  selectedInd = 0.obs;
  var isLoading = false.obs;
  var exploreCityModel = Rxn<ExploreCityModel>();
  var  searchController = TextEditingController().obs;
  //ExploreCityModel? exploreCityModel;


  void toggleType(String type) {
    selectedType.value = type;
  }


  /// ================= get category data API =================
  Future<void> getCityWiseData(
      String id,
      String key,
      String catId,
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
      ApiResponse apiResponse = await homeRepo.getCityData(
          id,
          key,
        catId,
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
      debugPrint("===================== Get city data Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        exploreCityModel.value = ExploreCityModel.fromJson(apiResponse.response!.data);

      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load city data');
      debugPrint("city data ❌ Error: $e");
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