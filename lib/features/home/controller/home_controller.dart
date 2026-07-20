


import 'dart:async';
import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/features/home/data/model/home_model.dart';
import 'package:fahader1/features/home/data/model/home_user_data_model.dart';
import 'package:fahader1/features/home/data/repository/home_repo.dart';
import 'package:fahader1/util/helper/sharepreference_class.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';




class HomeController extends GetxController {
  final DioClient dioClient;
  final HomeRepo homeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  HomeController({
    required this.dioClient,
    required this.homeRepo,
    required this.sharedPreferencesClass,
  });

  var userType = "".obs;
  void loadUserType() async {
    userType.value = await SharedPreferencesClass.getValue('user_type') ?? "";
  }

  /// demo city and demo city id
  var demoCity = "".obs;
  var demoCityId = "".obs;

  /// selected service snippest for view all
  var selectedServiceSnippetIndex = 0.obs;
  var selectedSnippetId = 0.obs;

  /// category id catching for explore by cat section
  var selectedCategoryId = ''.obs;
  var selectedCatName = ''.obs;

  /// category id catching for explore by cat section
  var selectedCityId = ''.obs;
  var selectedCityName = ''.obs;

  /// user id
  var userId = '0'.obs;

  /// selected city (reactive)
  var selectedCity = ''.obs;
  var cityId = '0'.obs;

  /// loading state
  var isHomeLoading = false.obs;
  var isHomeUserDataLoading = false.obs;

  var homeModel = Rxn<HomeModel>();
  var homeUserDataModel = Rxn<HomeUserDataModel>();
  // HomeModel? homeModel;
  //HomeUserDataModel? homeUserDataModel;

  @override
  void onInit() {
    super.onInit();
    loadUserType();
    _loadSavedCity();
    if (userType.value != "guest") {
      getUserHomeData();
    } else {
      getAllHomeData('0','0');
    }
  }

  /// ================= LOAD SAVED CITY =================
  Future<void> _loadSavedCity() async {
    final savedCity = await SharedPreferencesClass.getValue(AppConstants.cityName);
    final savedCotyId = await SharedPreferencesClass.getValue(AppConstants.cityId);
    final savedUserId = await SharedPreferencesClass.getValue(AppConstants.userId);


    if (kDebugMode) {
      print('🟡 PREF SAVED CITY: $savedCity');
      print('🟡 PREF SAVED CITY ID: $savedCotyId');
    }

    if (savedCity != null && savedCity.isNotEmpty) {
      selectedCity.value = savedCity;
    }

    if (savedCotyId != null && savedCotyId.isNotEmpty) {
      cityId.value = savedCotyId;
    }

    userId.value = savedUserId.toString();


    getAllHomeData(cityId.value.toString(),userId.value.toString());
  }

  /// ================= HOME API =================
  Future<void> getAllHomeData(String id,String userId) async {
    isHomeLoading.value = true;
    try {
      ApiResponse apiResponse = await homeRepo.getHomeAll(id,userId);
      debugPrint("===================== API RESPONSE: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        homeModel.value = HomeModel.fromJson(apiResponse.response!.data);


        update();
        final apiCityName = "All";

        /// 🔴 ONLY set API city if no city saved before
        if (selectedCity.value.isEmpty) {
          await SharedPreferencesClass.setValue(AppConstants.cityName,
            apiCityName,
          );

          selectedCity.value = apiCityName ;

          if (kDebugMode) {
            print('🟢 SET CITY FROM API (fallback): $apiCityName');
          }
        } else {
          if (kDebugMode) {
            print('✅ KEEPING USER SELECTED CITY: ${selectedCity.value}');
          }
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      debugPrint("❌ home api Error: $e");
    } finally {
      isHomeLoading.value = false;
      update();
    }
  }


  /// home user data model -------------------
  Future<void> getUserHomeData() async {
    isHomeUserDataLoading.value = true;
    try {
      ApiResponse apiResponse = await homeRepo.getHomeUserData();

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        homeUserDataModel.value = HomeUserDataModel.fromJson(apiResponse.response!.data);
        cityId.value = homeUserDataModel.value!.userCity!.cityId.toString();
        selectedCity.value = homeUserDataModel.value!.userCity!.cityName.toString();
        getAllHomeData(cityId.toString(),userId.value.toString());

      }
    } catch (e) {
      Get.snackbar('Error', "Failed to load home user's data");
      debugPrint("Error: $e");
    } finally {
      isHomeUserDataLoading.value = false;
    }
  }

  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }
}



// class HomeController extends GetxController {
//
//   final DioClient dioClient;
//   final HomeRepo homeRepo;
//   final SharedPreferencesClass sharedPreferencesClass;
//   HomeController({required this.dioClient,required this.homeRepo, required this.sharedPreferencesClass});
//
//    var selectedCity =  "".obs;
//
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     getAllHomeData();
//     _loadSavedCity();
//     final value = SharedPreferencesClass.getValue(AppConstants.cityName).toString() ?? '';
//     print('===================================selected value : $value');
//     super.onInit();
//   }
//
//
//   Future<void> _loadSavedCity() async {
//     final value =
//     await SharedPreferencesClass.getValue(AppConstants.cityName);
//     selectedCity.value = value ?? '';
//     print('================ selected city: $value');
//   }
//
//
//   /// get home data api ======================
//   var isHomeLoading = false.obs;
//   HomeModel? homeModel;
//   Future<void> getAllHomeData() async {
//     isHomeLoading.value = true;
//     try {
//       ApiResponse apiResponse = await homeRepo.getHomeAll();
//       debugPrint("===================== ${apiResponse.response}");
//
//       // Handle token expiration
//       handleTokenExpiration(apiResponse);
//
//       if (apiResponse.response!.statusCode == 200) {
//         homeModel = HomeModel.fromJson(apiResponse.response!.data);
//
//         final cityName = homeModel!.availableCities![0].name;
//
//         await SharedPreferencesClass.setValue(AppConstants.cityName, cityName);
//         selectedCity.value = cityName ?? 'N/A';
//
//       }
//
//
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to load room icons');
//       debugPrint("Error: $e");
//     } finally {
//       isHomeLoading.value = false;
//     }
//   }
//
//
//
//
//   void handleTokenExpiration(ApiResponse apiResponse) {
//     if (apiResponse.response?.statusCode == 401 &&
//         apiResponse.response?.data['status'] == "Token is Expired") {
//       Get.offAllNamed(LoginScreen.routeName);
//     }
//   }
//
//
// }