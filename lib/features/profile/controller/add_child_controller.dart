import 'package:fahader1/features/profile/controller/child_profile_controller.dart';
import 'package:fahader1/features/profile/data/model/all_child_model.dart';
import 'package:fahader1/features/profile/data/repository/child_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';

class AddChildController extends GetxController {

  final DioClient dioClient;
  final ChildRepo childRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  AddChildController({
    required this.dioClient,
    required this.childRepo,
    required this.sharedPreferencesClass,
  });


  ChildProfileController childProfileController = Get.find<ChildProfileController>();

  @override
  void onInit() {
    // TODO: implement onInit
    getAllChild();
    super.onInit();
  }

  final ImagePicker _picker = ImagePicker();
  var isLoading = false.obs;
  AllChildModel? allChildModel;
  var selectedChildImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
        selectedChildImage.value = pickedFile;

    }
  }


  /// ================= get all child API =================
  Future<void> getAllChild() async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await childRepo.getAllChild();
      debugPrint("===================== Get All Child Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        allChildModel = AllChildModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load home data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }



  /// add new child api ======================
  Future<bool> addChildInfo({
    required String name,
    required String gender,
    required String dateOfBirth,
    XFile? image,
  }) async {
    isLoading.value = true;

    try {
      Get.dialog(
        LoadingDialog(loadText: "Adding Child..."),
        barrierDismissible: false,
      );

      final apiResponse = await childRepo.addNewChild(
        name: name,
        gender: gender,
        dateOfBirth: dateOfBirth,
        image: image,
      );

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("Add Child API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Server connection failed',
        );
        return false;
      }

      final response = apiResponse.response!;
      final responseData = response.data;

      if (response.statusCode == 200 || response.statusCode == 201) {
        await dioClient.updateHeader();
        // Get.snackbar(
        //   'Success',
        //   'Child added successfully',
        // );

        await getAllChild();

        return true;
      }

      final errorMessage = responseData["message"] ?? "Failed to add child";
      Get.snackbar('Error', errorMessage);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Add Child Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }




  /// edit child api ======================
  Future<bool> editChildInfo({
    required String childId,
    required String name,
    required String gender,
    required String dateOfBirth,
    XFile? image,
  }) async {

    try {
      Get.dialog(
        LoadingDialog(loadText: "Editing Child Info"),
        barrierDismissible: false,
      );

      final apiResponse = await childRepo.editChild(
        childId: childId,
        name: name,
        gender: gender,
        dateOfBirth: dateOfBirth,
        image: image,
      );

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("Edit Child API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Server connection failed',
        );
        return false;
      }

      final response = apiResponse.response!;
      final responseData = response.data;

      if (response.statusCode == 200 || response.statusCode == 201) {
        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "Failed to edit child";
      Get.snackbar('Error', errorMessage);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Edit Child Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again.',
      );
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

}