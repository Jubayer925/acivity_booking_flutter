
import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../bottom_nav/controller/bottom_nav_controller.dart';
import '../../view_details/controller/details_controller.dart';
import '../data/repository/sign_in_repo.dart';

class LoginController extends GetxController {

  DioClient dioClient;
  SignInRepo signInRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  LoginController({
    required this.signInRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });


  @override
  void onInit() {
    // TODO: implement onInit
    loadSavedCredentials();
    super.onInit();
  }

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  var isLoading = false.obs;
  final box = GetStorage();
  var isChecked = false.obs;
  var isPasswordHidden = true.obs;
  late var selectedLang = (box.read('app_language') ?? 'en_US') == "en_US" ? "English".obs : "Arabic".obs;



  void toggleCheckbox() async {
    isChecked.value = !isChecked.value;

    if (isChecked.value) {
      // Save credentials
      await SharedPreferencesClass.setValue('saved_email', emailController.text);
      await SharedPreferencesClass.setValue('saved_password', passwordController.text);
      await SharedPreferencesClass.setBoolValue('remember_me', true);
    } else {
      // Clear saved data
      await SharedPreferencesClass.deleteKey('saved_email');
      await SharedPreferencesClass.deleteKey('saved_password');
      await SharedPreferencesClass.setBoolValue('remember_me', false);
    }
  }

  Future<void> loadSavedCredentials() async {
    final remember = await SharedPreferencesClass.getBoolValue('remember_me') ?? false;
    isChecked.value = remember;

    if (remember) {
      emailController.text = await SharedPreferencesClass.getValue('saved_email') ?? '';
      passwordController.text = await SharedPreferencesClass.getValue('saved_password') ?? '';
    }
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleLang(String value) {
    selectedLang.value = value;

    if(value == "English") {
      Get.updateLocale(const Locale('en', 'US'));
      box.write('app_language', 'en_US');
    } else {
      Get.updateLocale(const Locale('ar', 'SA'));
      box.write('app_language', 'ar_SA');
    }
  }


  Future<bool> signInInfo() async {
    isLoading.value = true;

    try {
      final data = {
        "email": emailController.text.toString(),
        "password": passwordController.text.toString()};

      final apiResponse = await signInRepo.signInData(data);
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 && responseData["auth_token"] != null) {
        final token = responseData["auth_token"].toString();
        final userId = responseData["user_id"].toString();

        await SharedPreferencesClass.setValue('user_type', 'user');
        await SharedPreferencesClass.setValue(AppConstants.isLogIn, "true");
        await SharedPreferencesClass.setValue(AppConstants.token, token);
        await SharedPreferencesClass.setValue(AppConstants.userId, userId);

        if (isChecked.value) {
          await SharedPreferencesClass.setValue('saved_email', emailController.text);
          await SharedPreferencesClass.setValue('saved_password', passwordController.text);
          await SharedPreferencesClass.setBoolValue('remember_me', true);
        }

        await dioClient.updateHeader();

        final tokei =  await SharedPreferencesClass.getValue(AppConstants.token);
        final isLogin = await SharedPreferencesClass.getValue(AppConstants.isLogIn);
        final savedUserId = await SharedPreferencesClass.getValue(AppConstants.userId);
        final ckUserType = await SharedPreferencesClass.getValue('user_type');
        if (kDebugMode) {
          print("User type is =================== $ckUserType");
          print('=======================================login controller token:$tokei');
          print('=======================================login controller isLogin:$isLogin');
          print('=======================================login controller user id is:$savedUserId');
        }

        Get.offNamed(UserBottomNavScreen.routeName);
        final DetailsController detailsController = Get.find<DetailsController>();
        detailsController.userType.value = 'user';
        final home = Get.find<HomeController>();
        home.userType.value = 'user';
        final UserBottomNavController bottomNavController = Get.find<UserBottomNavController>();
        bottomNavController.userType.value = 'user';
        return true;
      }

      final errorMessage = responseData["message"] ?? "Login failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Login Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


}