

import 'dart:async';

import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../data/repository/sign_up_repo.dart';
import '../view/widget/register_success.dart';

class VerifyPhoneController extends GetxController {

  DioClient dioClient;
  SignUpRepo signUpRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  VerifyPhoneController({
    required this.signUpRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  var start = 30.obs;
  var canResend = false.obs;
  var isLoading = false.obs;
  var otpCode = ''.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    canResend.value = false;
    start.value = 30;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value == 0) {
        canResend.value = true;
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  void resendCode() async {
    if (canResend.value) {


      startTimer();
    }
  }

  void updateOtp(String code) {
    otpCode.value = code;
  }


  /// sign up otp verify  ======================
  Future<bool> signUpOtpVerifyInfo({
    required String mobile,
    required String otp,
    required BuildContext context
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "mobile": mobile,
        "otp": otp,
      };

      Get.dialog(
        LoadingDialog(loadText: "Verify OTP..."),
        barrierDismissible: false,
      );

      final apiResponse = await signUpRepo.signUpOtpVerify(data);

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
        Get.dialog(
          RegisterSuccessDialogue(),
          barrierDismissible: false,
        );

        Future.delayed(const Duration(seconds: 2), () {
          if (Get.isDialogOpen == true) {
            Get.back();
          }
          Get.toNamed(LoginScreen.routeName);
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

}