import 'package:fahader1/features/recipent/data/model/redeem_model.dart';
import 'package:fahader1/features/recipent/data/repo/recipent_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../view/widget/gift_booked_dialogue.dart';

class RedeemGiftController extends GetxController {

  final DioClient dioClient;
  final RecipientRepo recipientRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  RedeemGiftController({
    required this.dioClient,
    required this.recipientRepo,
    required this.sharedPreferencesClass,
  });

  var selectedDateRange = "".obs;
  var selectedTimeRange = "".obs;
  var selectedScheduleId = 0.obs; // store schedule id
  var selectedTimeSlotId = 0.obs; // store time slot id
  var isLoading = false.obs;
  RedeemModel? redeemModel;

  var dateList = <String>[].obs;
  var timeList = <String>[].obs;

  @override
  void onInit() {
    getRedeemDetails();
    super.onInit();
  }

  /// ================= get redeemDetails API =================
  Future<void> getRedeemDetails() async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await recipientRepo.getRedeemDetails();
      debugPrint("===================== Get recipient Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        redeemModel = RedeemModel.fromJson(apiResponse.response!.data);

        /// ---------- FILL DATE LIST ----------
        dateList.clear();
        for (var item in redeemModel?.schedulesTimeSlots ?? []) {
          if (item.scheduleDisplayName != null) {
            dateList.add(item.scheduleDisplayName!);
          }
        }

        /// set default selected date
        if (dateList.isNotEmpty) {
          selectedDateRange.value = dateList.first;
          updateTimeSlots(dateList.first);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load redeem data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }


  ///  post redeem api  ======================
  Future<bool> redeemApiInfo({
    required String token,
    required String scheduleId,
    required String timeSlotId,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "token": token,
        "schedule_id": scheduleId,
        "time_slot_id": timeSlotId,
      };

      Get.dialog(
        LoadingDialog(loadText: "Redeem..."),
        barrierDismissible: false,
      );

      final apiResponse = await recipientRepo.redeemNow(data);

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200) {
        Get.dialog(
          GiftBookedDialogue(),
        );
        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? " verify failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print(" verify Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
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

  /// ================= UPDATE TIME SLOTS =================
  void updateTimeSlots(String selectedDate) {
    timeList.clear();
    selectedTimeSlotId.value = 0; // reset

    final schedule = redeemModel?.schedulesTimeSlots
        ?.firstWhereOrNull(
          (e) => e.scheduleDisplayName == selectedDate,
    );

    if (schedule != null) {
      selectedScheduleId.value = schedule.id ?? 0; // store schedule id
      for (var slot in schedule.timeSlots ?? []) {
        if (slot.name != null) {
          timeList.add(slot.name!);
        }
      }

      if (timeList.isNotEmpty) {
        selectedTimeRange.value = timeList.first;
        selectedTimeSlotId.value = schedule.timeSlots?.first.id ?? 0; // store first time slot id
      }
    } else {
      selectedTimeRange.value = '';
      selectedScheduleId.value = 0;
    }
  }

  /// ================= UPDATE SELECTED TIME SLOT =================
  void selectTimeSlot(String timeName) {
    selectedTimeRange.value = timeName;

    final schedule = redeemModel?.schedulesTimeSlots
        ?.firstWhereOrNull(
          (e) => e.scheduleDisplayName == selectedDateRange.value,
    );

    if (schedule != null) {
      final slot = schedule.timeSlots
          ?.firstWhereOrNull((e) => e.name == timeName);
      selectedTimeSlotId.value = slot?.id ?? 0;
    }
  }
}
