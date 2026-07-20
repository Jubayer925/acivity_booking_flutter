import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class RecipientRepo{

  DioClient dioClient;
  RecipientRepo({required this.dioClient});


  /// for get redeem details
  Future<ApiResponse> getRedeemDetails() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.redeemDetails,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> redeemNow(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.redeemGift,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

