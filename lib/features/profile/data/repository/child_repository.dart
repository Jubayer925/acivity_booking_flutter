


import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class ChildRepo{
  DioClient dioClient;

  ChildRepo({required this.dioClient});


  /// get child profile data
  Future<ApiResponse> getChildProfile( String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getChildProfile + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get all child data
  Future<ApiResponse> getAllChild() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllChild,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add child api
  Future<ApiResponse> addNewChild({
    required String name,
    required String gender,
    required String dateOfBirth,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'name': name,
        'gender': gender,
        'date_of_birth': dateOfBirth,
        if (image != null)
          'image': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addChild,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// edit child api
  Future<ApiResponse> editChild({
    required String name,
    required String gender,
    required String dateOfBirth,
    required String childId,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'name': name,
        'child_id': childId,
        'gender': gender,
        'date_of_birth': dateOfBirth,
        if (image != null)
          'image': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.editChild,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}