import 'package:fahader1/features/favorite/data/model/favourite_model.dart';
import 'package:fahader1/features/favorite/data/repository/favourite_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';

class FavouriteController extends GetxController {

  final DioClient dioClient;
  final FavouriteRepo favouriteRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  FavouriteController({
    required this.dioClient,
    required this.favouriteRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    getAllFavouriteData();
    super.onInit();
  }

  var selectedType = "withPhoto".obs;
  var isLoading = false.obs;
  var isRemoveLoading = false.obs;
  FavouriteModel? favouriteModel;

  void toggleType(String type) {
    selectedType.value = type;
  }


  /// ================= get favourite API =================
  Future<void> getAllFavouriteData() async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await favouriteRepo.getFavourite();
      debugPrint("===================== Favorite Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        favouriteModel = FavouriteModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }


  /// Add favourite ======================
  Future<bool> addFavInfo({
    required String activityId,
  }) async {
    isLoading.value = true;

    try {
      final data = {"activity_id": activityId,};

      final apiResponse = await favouriteRepo.addFavourite(data);
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200) {
        Get.snackbar('Success', 'Added to favourite');
        await getAllFavouriteData();
        return true;
      }

      final errorMessage = responseData["message"] ?? "Add to favourite failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Add to favourite Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  /// remove favourite ======================
  Future<bool> removeFavInfo({
    required String activityId,
  }) async {
    isRemoveLoading.value = true;

    try {
      final data = {"activity_id": activityId,};

      final apiResponse = await favouriteRepo.removeFavourite(data);
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200) {
        Get.snackbar('Success', 'Removed from Favourite');
        getAllFavouriteData();
        return true;
      }

      final errorMessage = responseData["message"] ?? "remove to favourite failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Remove favourite Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isRemoveLoading.value = false;
    }
  }


  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    // if (apiResponse.response?.statusCode == 403) {
    //   Get.offAllNamed(LoginScreen.routeName);
    // }
  }
}
