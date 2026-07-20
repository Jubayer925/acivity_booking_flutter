


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class CartRepo{
  DioClient dioClient;

  CartRepo({required this.dioClient});


  /// get service details
  Future<ApiResponse> getCartData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getCartDetails ,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get child for cart
  Future<ApiResponse> getChildForCart() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getChildForCart ,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add tag child
  Future<ApiResponse> tagChild(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.tagChild,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// add tag child
  Future<ApiResponse> cartRemoveInfo(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.cartRemove,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// cart checkout
  Future<ApiResponse> checkoutCart(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.cartCheckout,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// cart clear
  Future<ApiResponse> clearCart() async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.clearCart,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// payment confirm
  Future<ApiResponse> confirmPayment(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.paymentConfirm,
        data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// redeem
  Future<ApiResponse> cartRedeem(var data) async {
    try {
      Response response = await dioClient.post(
          AppConstants.baseUrl+AppConstants.redeem,
          data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// apply discount code
  Future<ApiResponse> applyDiscountCode(var data) async {
    try {
      Response response = await dioClient.post(
          AppConstants.baseUrl+AppConstants.applyDiscount,
          data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}