
import 'package:fahader1/features/auth/data/repository/sign_up_repo.dart';
import 'package:fahader1/features/auth/view/screen/login_screen.dart';
import 'package:fahader1/features/auth/view/screen/reset_pass_screen.dart';
import 'package:fahader1/features/auth/view/screen/verify_phone_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../view/screen/forgot_otp_verify.dart';

class SignupController extends GetxController {

  DioClient dioClient;
  SignUpRepo signUpRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  SignupController({
    required this.signUpRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  var isChecked = false.obs;
  var isLoading = false.obs;
  var isPasswordHidden = true.obs;
  var selectedPhone = "".obs;
  var resetPassToken = "".obs;

  var phone = ''.obs;
  var countryCode = '+966'.obs;

  void setPhone(String value) => phone.value = value;
  void setCountry(String code) => countryCode.value = code;


  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }



  /// sign up api ======================
  Future<bool> signUpInfo({
    required String email,
    required String password,
    required String name,
    required String mobile,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "name": name,
        "email": email,
        "password": password,
        "mobile": mobile,
      };

      final apiResponse = await signUpRepo.signUpData(data);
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
        Get.toNamed(VerifyPhoneScreen.routeName);
        return true;
      }

      final errorMessage = responseData["message"] ?? "Sign up failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Sign up Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }



  /// Forgot password api  ======================
  Future<bool> forgotPasswordInfo({
    required String mobile,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "mobile": mobile,
      };

      Get.dialog(
        LoadingDialog(loadText: "Forgot OTP..."),
        barrierDismissible: false,
      );

      final apiResponse = await signUpRepo.forgotPassword(data);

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
        Get.toNamed(ForgotOtpVerifyScreen.routeName);

        return true;
      }

      final errorMessage = responseData["message"] ?? "Forgot password failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Forgot password Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  /// Forgot password otp verify  ======================
  Future<bool> forgotOtpVerifyInfo({
    required String mobile,
    required String otp,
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

      final apiResponse = await signUpRepo.forgotOtpVerify(data);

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
        resetPassToken.value = responseData["token"].toString();
        await dioClient.updateHeader();
        Get.toNamed(ResetPassScreen.routeName);

        return true;
      }

      final errorMessage = responseData["message"] ?? "Otp verify failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Otp verify Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// reset pass api  ======================
  Future<bool> resetNewPassInfo({
    required String newPass,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "new_password": newPass,
        "token" : resetPassToken.value.toString(),
        "mobile" : selectedPhone.value.toString()
      };

      Get.dialog(
        LoadingDialog(loadText: "Reset Password..."),
        barrierDismissible: false,
      );

      final apiResponse = await signUpRepo.resetNewPass(data);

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
        Get.snackbar('Success', 'Password Rest Success, Please Login Again');
        Get.toNamed(LoginScreen.routeName);

        return true;
      }

      final errorMessage = responseData["message"] ?? "Reset Pass failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Reset Pass Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


}