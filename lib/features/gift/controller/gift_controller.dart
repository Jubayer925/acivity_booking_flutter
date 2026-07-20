

import 'package:fahader1/features/gift/data/repo/gift_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';

class GiftController extends GetxController {

  final DioClient dioClient;
  final GiftRepo giftRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  GiftController({
    required this.dioClient,
    required this.giftRepo,
    required this.sharedPreferencesClass,
  });

  var selectedItemCount = 1.obs;
  var isAddLoading = false.obs;

  /// for gift check out
  var orderId = "".obs;
  var giftId = "".obs;
  var totalAmount = "".obs;
  var invoiceId = "".obs;
  var recipientName = "".obs;



  Future<bool> giftAddToCartInfo({
    required String productId,
    required String quantity,
    required String receiverName,
    required String receiverPhone,
    required String receiverEmail,
    required String message,
  }) async {
    isAddLoading.value = true;

    try {
      final data = {
          "product_id": productId,
          "quantity": quantity,
          "receiver": {
            "name": receiverName,
            "phone": receiverPhone,
            "email": receiverEmail
          },
          "message": message
      };

      Get.dialog(
        LoadingDialog(loadText: "Adding.."),
        barrierDismissible: false,
      );

      final apiResponse = await giftRepo.addToCartData(data);
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200) {

        orderId.value = responseData['order_id'].toString();
        giftId.value = responseData['gift_id'].toString();
        totalAmount.value = responseData['total_amount'].toString();

        if(kDebugMode) {
          print(orderId.value.toString());
          print(giftId.value.toString());
          print(totalAmount.value.toString());
        }

        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "add cart failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("add cart Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isAddLoading.value = false;
    }
  }


  Future<bool> giftCheckoutInfo() async {
    isAddLoading.value = true;

    try {
      final data = {
        "order_id": orderId.value.toString(),
        "gift_id": giftId.value.toString(),
        "total_amount": totalAmount.value.toString()
      };

      Get.dialog(
        LoadingDialog(loadText: "Checkout.."),
        barrierDismissible: false,
      );

      final apiResponse = await giftRepo.giftCheckout(data);
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200) {

        invoiceId.value = responseData['data']['invoice_id'].toString();
        if(kDebugMode) {
          print(invoiceId.value.toString());
        }

        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "add cart failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("add cart Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isAddLoading.value = false;
    }
  }

}