


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class ServiceRepo{
  DioClient dioClient;

  ServiceRepo({required this.dioClient});


  /// get service details
  Future<ApiResponse> getServiceDetails(String id, String userId) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.serviceDetails}$id?user_id=$userId",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add to cart
  Future<ApiResponse> addToCartData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addCart,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}