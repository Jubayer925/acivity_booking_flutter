import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class BookingRepo {
  DioClient dioClient;

  BookingRepo({required this.dioClient});


  /// get bookings data
  Future<ApiResponse> getBookings(String type) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getBookings + type,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get bookings data
  Future<ApiResponse> getGifts() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getGifts,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}