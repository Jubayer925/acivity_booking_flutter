


import 'package:fahader1/features/bookings_and_gifts/data/model/gift_model.dart';
import 'package:fahader1/features/bookings_and_gifts/data/repository/booking_reopsitory.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../data/model/bookings_model.dart';

class BookingsController extends GetxController {

  final DioClient dioClient;
  final BookingRepo bookingRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  BookingsController({
    required this.dioClient,
    required this.bookingRepo,
    required this.sharedPreferencesClass,
  });


  @override
  void onInit() {
    // TODO: implement onInit
    getBookingsData("current");
    super.onInit();
  }

  var selectedTab = "bookings".obs;
  var selectedCat = "Current".obs;
  var isLoading = false.obs;
  final Rxn<BookingsModel> bookingsModel = Rxn<BookingsModel>();
  GiftModel? giftModel;



  void toggleTab(String tab) {
    selectedTab.value = tab;
  }

  void toggleCat(String cat) {
    selectedCat.value = cat;

  }


  /// ================= get booking API =================
  Future<void> getBookingsData(String type) async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await bookingRepo.getBookings(type);
      debugPrint("===================== Get bookings Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        bookingsModel.value = BookingsModel.fromJson(apiResponse.response!.data);

      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load bookings data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }



  /// ================= get gifts API =================
  Future<void> getGiftsData() async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await bookingRepo.getGifts();
      debugPrint("===================== Get gifts Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        giftModel = GiftModel.fromJson(apiResponse.response!.data);

      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403) {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }

}