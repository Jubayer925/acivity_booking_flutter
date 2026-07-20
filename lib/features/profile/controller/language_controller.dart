

import 'dart:ui';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  final box = GetStorage();
  final RxString selectedLang = "English".obs;

  @override
  void onInit() {
    super.onInit();

    String storedLang = box.read('app_language') ?? 'en_US';

    if (storedLang == 'en_US') {
      selectedLang.value = "English";
    } else {
      selectedLang.value = "Arabic";
    }

    // ✅ SAFE: run after build is finished
    Future.microtask(() {
      Get.updateLocale(
        storedLang == 'en_US'
            ? const Locale('en', 'US')
            : const Locale('ar', 'SA'),
      );
    });
  }

  void toggleLang(String value) {
    selectedLang.value = value;

    if (value == "English") {
      box.write('app_language', 'en_US');
      Get.updateLocale(const Locale('en', 'US'));
    } else {
      box.write('app_language', 'ar_SA');
      Get.updateLocale(const Locale('ar', 'SA'));
    }

  }
}
