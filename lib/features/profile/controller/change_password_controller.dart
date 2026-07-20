




import 'package:fahader1/common/widgets/loading_dialogue.dart';
import 'package:fahader1/features/profile/data/repository/change_pass_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';

class ChangePasswordController extends GetxController {

  DioClient dioClient;
  ChangePassRepo changePassRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ChangePasswordController({
    required this.changePassRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  var isPasswordHidden = true.obs;
  var isNewPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;
  var isLoading = false.obs;



  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleNewPasswordVisibility() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }


  /// change api ======================
  Future<bool> changePassInfo({
    required String oldPassword,
    required String newPassword,
    required BuildContext context,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "old_password": oldPassword,
        "new_password": newPassword,
      };

      Get.dialog(
        LoadingDialog(loadText: "Changing password..."),
        barrierDismissible: false,
      );


      final apiResponse = await changePassRepo.changePassData(data);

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
        await dioClient.updateHeader();
        Get.snackbar('Success', 'Password changed successfully');
        Get.back();
        return true;
      }

      final errorMessage = responseData["message"] ?? "Changing password failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Change Pass Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


}