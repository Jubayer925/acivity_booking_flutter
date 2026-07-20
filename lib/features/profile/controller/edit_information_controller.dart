
import 'dart:async';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditInformationController extends GetxController {

  var selectedPhone = "".obs;
  var start = 30.obs;
  var canResend = false.obs;
  var isLoading = false.obs;
  var otpCode = ''.obs;

  final ImagePicker _picker = ImagePicker();
  var selectedChildImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedChildImage.value = pickedFile;

    }
  }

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

}