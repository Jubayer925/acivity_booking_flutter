


import 'package:get/get.dart';

class PaymentController extends GetxController {

  var selectedMethod = "card".obs;

  void toggleMethod(String method) {
    selectedMethod.value = method;
  }

}
