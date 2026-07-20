import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';

class SignInRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  SignInRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for sign in repo
  Future<ApiResponse> signInData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.signIn,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

