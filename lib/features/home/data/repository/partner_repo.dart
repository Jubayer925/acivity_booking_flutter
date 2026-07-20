


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class PartnersRepo{
  DioClient dioClient;

  PartnersRepo({required this.dioClient});


  /// get single partner data
  Future<ApiResponse> getPartnerData(dynamic id, String userId) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.partnerDetails+id+"?user_id=$userId",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get snippet data
  Future<ApiResponse> getSnippetData(
      dynamic id,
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
      String userId,
      ) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.exploreServiceSnippet}$id?keyword=$key&price_min=$priceMin&price_max=$priceMax&gender=$gender&instructor_gender=$instructorGender&city_id=$cityId&age_min=$ageMin&age_max=$ageMax&accepts_special_needs=$acceptsSpecialNeeds&subscription_type=$subscriptionType&category_id=$catId&user_id=$userId",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}