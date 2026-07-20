


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class HomeRepo{
  DioClient dioClient;

  HomeRepo({required this.dioClient});


  /// get home data
  Future<ApiResponse> getHomeAll(String cityId,String userId) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.getHome}$cityId&user_id=$userId",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get explore by cat data
  Future<ApiResponse> getCatData(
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
      String userId,
      ) async {
    try {
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.exploreByCat}$id?keyword=$key&limit=1005&price_min=$priceMin&price_max=$priceMax&gender=$gender&instructor_gender=$instructorGender&city_id=$cityId&age_min=$ageMin&age_max=$ageMax&accepts_special_needs=$acceptsSpecialNeeds&subscription_type=$subscriptionType&user_id=$userId',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get explore by city data
  Future<ApiResponse> getCityData(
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
      String userId,
      ) async {
    try {
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.exploreByCity}$id?keyword=$key&limit=1005&price_min=$priceMin&price_max=$priceMax&gender=$gender&instructor_gender=$instructorGender&age_min=$ageMin&age_max=$ageMax&accepts_special_needs=$acceptsSpecialNeeds&subscription_type=$subscriptionType&category_id=$catId&user_id=$userId',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get home user data
  Future<ApiResponse> getHomeUserData() async {
    try {
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.userHome}',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get explore by cat data
  Future<ApiResponse> searchProductDetails(
      String keyword,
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
      String userId,
      ) async {
    try {
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.searchProducts}$keyword&price_min=$priceMin&price_max=$priceMax&gender=$gender&instructor_gender=$instructorGender&city_id=$cityId&age_min=$ageMin&age_max=$ageMax&accepts_special_needs=$acceptsSpecialNeeds&subscription_type=$subscriptionType&category_id=$catId&user_id=$userId',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}