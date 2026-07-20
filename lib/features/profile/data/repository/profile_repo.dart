import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class ProfileRepo {
  DioClient dioClient;

  ProfileRepo({required this.dioClient});


  /// get profile data
  Future<ApiResponse> getProfile() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getProfile,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// edit profile api
  Future<ApiResponse> editProfile({
    required String name,
    required String phone,
    required String email,
    required String cityId,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'phone': phone,
        'name': name,
        'email': email,
        'city_id': cityId,
        if (image != null)
          'image': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.editProfile,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// edit profile with otp api
  Future<ApiResponse> editProfileOtp({
    required String name,
    required String otp,
    required String phone,
    required String email,
    required String cityId,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'phone': phone,
        'otp': otp,
        'name': name,
        'email': email,
        'city_id': cityId,
        if (image != null)
          'image': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.parentEditVerifyOtp,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// delete profile api
  Future<ApiResponse> deleteAccount() async {

    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.deleteAccount,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}