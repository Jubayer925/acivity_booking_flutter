import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';

class ChangePassRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  ChangePassRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for sign up
  Future<ApiResponse> changePassData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.changePassword,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

