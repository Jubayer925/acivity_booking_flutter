import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';

class SignUpRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  SignUpRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for sign up
  Future<ApiResponse> signUpData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.signUp,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for sign otp verify
  Future<ApiResponse> signUpOtpVerify(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.signUpOtpVerify,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for forgot password
  Future<ApiResponse> forgotPassword(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.forgotPassword,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for forgot otp verify
  Future<ApiResponse> forgotOtpVerify(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.forgotOtpVerify,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for reset pass api
  Future<ApiResponse> resetNewPass(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.resetNewPass,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

