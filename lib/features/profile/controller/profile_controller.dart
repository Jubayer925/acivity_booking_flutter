import 'dart:io';
import 'package:fahader1/features/profile/data/model/profile_model.dart';
import 'package:fahader1/features/profile/data/repository/profile_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../../bottom_nav/view/screen/bottom_nav_screen.dart';
import '../view/screen/edit_verification_screen.dart';

class ProfileController extends GetxController {
  final DioClient dioClient;
  final ProfileRepo profileRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ProfileController({
    required this.dioClient,
    required this.profileRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    getProfile();
    super.onInit();
  }

  final ImagePicker _picker = ImagePicker();

  Rx<File?> selectedImage = Rx<File?>(null);
  var isLoading = false.obs;
  var isDeleteLoading = false.obs;
  ProfileModel? profileModel;

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
  }

  /// ================= get profile API =================
  Future<void> getProfile() async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await profileRepo.getProfile();
      debugPrint(
          "===================== Get All Child Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        profileModel = ProfileModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// edit profile api ======================
  Future<bool> editProfileInfo({
    required String name,
    required String phone,
    required String email,
    required String cityId,
    XFile? image,
    required BuildContext context,
  }) async {
    isLoading.value = true;

    try {
      // Show loading dialog
      Get.dialog(
        LoadingDialog(loadText: "Updating Profile..."),
        barrierDismissible: false,
      );

      // Call API
      final apiResponse = await profileRepo.editProfile(
        phone: phone,
        name: name,
        email: email,
        cityId: cityId,
        image: image,
      );

      // Close loading dialog
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      // Debug log
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      // Check if response is null
      if (apiResponse.response == null) {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Server connection failed',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }

      final responseData = apiResponse.response!.data;

      // Check if response is successful (status: true)
      if (responseData["status"] == true) {
        // Check if OTP is required
        bool otpRequired = responseData["otp_required"] == true;

        if (kDebugMode) {
          print("OTP Required: $otpRequired");
        }

        if (otpRequired) {
          // ============ OTP REQUIRED - ADD YOUR FUNCTIONALITY HERE ============
          // This is where you handle the OTP required scenario
          // Example: Navigate to OTP verification screen or show OTP input dialog

          String message = responseData["message"] ?? "OTP verification required";

          // Show OTP required message
          Get.snackbar(
            'OTP Required',
            message,
            duration: Duration(seconds: 3),
          );

          Get.to(
                () => EditVerificationScreen(
              phone: phone,
              name: name,
              email: email,
              cityId: cityId,
              image: image,
            ),
          );

          return false;

        } else {
          // OTP not required - update headers and show success message
          await dioClient.updateHeader();

          Get.snackbar(
            'Success',
            responseData["message"] ?? 'Profile updated successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );

          return true;
        }
      } else {
        // Handle error case (status: false)
        final errorMessage =
            responseData["message"] ?? "Profile update failed";
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Profile update Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// delete account ======================
  Future<bool> deleteAccountInfo() async {
    isDeleteLoading.value = true;

    try {
      Get.dialog(
        LoadingDialog(loadText: "Deleting Account..."),
        barrierDismissible: false,
      );

      final apiResponse = await profileRepo.deleteAccount();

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
        await SharedPreferencesClass.setValue('saved_email', "");
        await SharedPreferencesClass.setValue('saved_password', "");
        await SharedPreferencesClass.setValue(AppConstants.isLogIn, "false");
        Get.toNamed(LoginScreen.routeName);
        return true;
      }

      final errorMessage = responseData["message"] ?? "Deleting failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Deleting Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isDeleteLoading.value = false;
    }
  }


  /// profile edit otp verify
  Future<bool> editVerifyOtpInfo({
    required String name,
    required String otp,
    required String phone,
    required String email,
    required String cityId,
    XFile? image,
    required BuildContext context
  }) async {
    isLoading.value = true;

    try {

      Get.dialog(
        LoadingDialog(loadText: "Verify OTP..."),
        barrierDismissible: false,
      );

      final apiResponse = await profileRepo.editProfileOtp(
        otp: otp,
        phone: phone,
        name: name,
        email: email,
        cityId: cityId,
        image: image,);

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

        Get.snackbar("Success", "Profile Updated Successful");
        getProfile();
        Future.delayed(const Duration(seconds: 2), () {
          if (Get.isDialogOpen == true) {
            Get.back();
          }
          Get.toNamed(UserBottomNavScreen.routeName);
        });

        return true;
      }

      final errorMessage = responseData["message"] ?? "Sign up verify failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Sign up otp Error: $e\n$stackTrace");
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
}