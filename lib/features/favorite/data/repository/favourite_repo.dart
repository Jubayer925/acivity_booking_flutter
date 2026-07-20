


import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class FavouriteRepo{
  DioClient dioClient;

  FavouriteRepo({required this.dioClient});


  /// get favourite data
  Future<ApiResponse> getFavourite() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getFavourites,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add favourite api
  Future<ApiResponse> addFavourite(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addFavourite,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// remove favourite api
  Future<ApiResponse> removeFavourite(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.removeFavourite,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}