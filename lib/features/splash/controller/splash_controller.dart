

import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';
import '../../bottom_nav/view/screen/bottom_nav_screen.dart';

class SplashController extends GetxController {

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() async {
     log("Timer is calling ....................");
    _timer = Timer(Duration(seconds: 2), () async {
      final status = await SharedPreferencesClass.getValue(AppConstants.isLogIn);
      if (kDebugMode) {
        print("============== login status is : $status");
      }

      if(status == "true") {
        Get.offAllNamed(UserBottomNavScreen.routeName);
      }
      else {
        Get.offAllNamed(LoginScreen.routeName);
      }

    });
  }


  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}