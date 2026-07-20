


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class GiftRepo{
  DioClient dioClient;

  GiftRepo({required this.dioClient});

  /// add to cart gift
  Future<ApiResponse> addToCartData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.giftCartAdd,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// gift checkout
  Future<ApiResponse> giftCheckout(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.giftChekout,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}