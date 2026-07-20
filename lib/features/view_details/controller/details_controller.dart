import 'package:fahader1/features/view_details/data/model/service_details_model.dart';
import 'package:fahader1/features/view_details/data/repo/service_repo.dart';
import 'package:get/get.dart';
import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';

class DetailsController extends GetxController {
  final DioClient dioClient;
  final ServiceRepo serviceRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  DetailsController({
    required this.dioClient,
    required this.serviceRepo,
    required this.sharedPreferencesClass,
  });

  var selectedScheduleId = 0.obs;
  var selectedTimeSlotId = 0.obs;
  var selectedItemCount = 1.obs;

  var userType = "".obs;
  void loadUserType() async {
    userType.value = await SharedPreferencesClass.getValue('user_type') ?? "";
  }

  /// 👇 default hint text
  var selectedDateRange = "Select Date".obs;
  var selectedTimeRange = "Select Time".obs;

  var isLoading = false.obs;
  var isDescriptionExpanded = false.obs;

  ServiceDetailsModel? serviceDetailsModel;

  var dateList = <String>[].obs;
  var timeList = <String>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    loadUserType();
    selectedItemCount.value = 1;
    super.onInit();
  }

  void toggleDescriptionExpanded() {
    isDescriptionExpanded.value = !isDescriptionExpanded.value;
  }

  /// ================= VALIDATION FOR BOOK NOW =================
  bool validateDateAndTime() {
    if (selectedScheduleId.value == 0 ||
        selectedTimeSlotId.value == 0 ||
        selectedDateRange.value == "Select Date" ||
        selectedTimeRange.value == "Select Time") {
      Get.snackbar(
        "Required",
        "Please select date and time before booking",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    return true;
  }

  /// ================= ADD TO CART =================
  Future<bool> addToCartInfo({
    required String productId,
    required String quantity,
    required String scheduleId,
    required String timeSlotId,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "product_id": productId,
        "quantity": quantity,
        "service_schedule_id": scheduleId,
        "time_slot_id": timeSlotId,
      };

      Get.dialog(
        LoadingDialog(loadText: "Adding.."),
        barrierDismissible: false,
      );

      final apiResponse = await serviceRepo.addToCartData(data);

      if (Get.isDialogOpen == true) Get.back();

      if (apiResponse.response?.statusCode == 200) {
        await dioClient.updateHeader();
        return true;
      }

      final message = apiResponse.message;

      if (apiResponse.response?.statusCode == 403) {
        Get.snackbar('Failed', message ?? "Add to cart failed");
        return false;
      }

      Get.snackbar('Error', apiResponse.message ?? "Add to cart failed");
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= GET SERVICE DETAILS =================
  Future<void> getServiceDetailsData(String id,String userId) async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await serviceRepo.getServiceDetails(id,userId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200) {
        serviceDetailsModel =
            ServiceDetailsModel.fromJson(apiResponse.response!.data);

        timeList.clear();
        dateList.clear();
        final seen = <String>{};

        for (var item in serviceDetailsModel?.schedulesTimeSlots ?? []) {
          if (item.scheduleDisplayName != null &&
              !seen.contains(item.scheduleDisplayName)) {
            seen.add(item.scheduleDisplayName!);
            dateList.add(item.scheduleDisplayName!);
          }
        }

        /// 👇 reset to hint text
        selectedDateRange.value = "Select Date";
        selectedTimeRange.value = "Select Time";
        selectedScheduleId.value = 0;
        selectedTimeSlotId.value = 0;
      }
    } catch (_) {
      Get.snackbar('Error', 'Failed to load data');
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= UPDATE TIME SLOTS =================
  void updateTimeSlots(String selectedDate) {
    timeList.clear();
    selectedTimeSlotId.value = 0;

    selectedDateRange.value = selectedDate;
    selectedTimeRange.value = "Select Time";

    final schedule = serviceDetailsModel?.schedulesTimeSlots
        ?.firstWhereOrNull((e) => e.scheduleDisplayName == selectedDate);

    if (schedule != null) {
      selectedScheduleId.value = schedule.id ?? 0;
      timeList.addAll(
          schedule.timeSlots?.map((e) => e.name ?? "").toList() ?? []);
    }
  }

  /// ================= SELECT TIME SLOT =================
  void selectTimeSlot(String timeName) {
    selectedTimeRange.value = timeName;

    final schedule = serviceDetailsModel?.schedulesTimeSlots
        ?.firstWhereOrNull((e) => e.scheduleDisplayName == selectedDateRange.value);

    final slot =
    schedule?.timeSlots?.firstWhereOrNull((e) => e.name == timeName);

    selectedTimeSlotId.value = slot?.id ?? 0;
  }

  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403) {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }

}
