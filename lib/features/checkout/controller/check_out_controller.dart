

import 'package:fahader1/features/bottom_nav/view/screen/bottom_nav_screen.dart';
import 'package:fahader1/features/checkout/data/model/cart_child_model.dart';
import 'package:fahader1/features/checkout/data/model/cart_model.dart';
import 'package:fahader1/features/checkout/data/repo/cart_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/view/screen/login_screen.dart';

class CheckOutController extends GetxController {

  final DioClient dioClient;
  final CartRepo cartRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  CheckOutController({
    required this.dioClient,
    required this.cartRepo,
    required this.sharedPreferencesClass,
  });


  var  cuponController = TextEditingController().obs;
  CartChildsModel? cartChildModel;
  CartModel? cartModel;
  var isLoading = false.obs;
  var isChildForLoading = false.obs;
  var isTagChildLoading = false.obs;
  var isCheckoutLoading = false.obs;
  var isClearLoading = false.obs;
  RxString selectedChild = "".obs;
  var invoiceId = "".obs;


  // @override
  // void onInit() {
  //   // TODO: implement onInit
  //   getAllCartData();
  //   getChildForCartData();
  //   super.onInit();
  // }

  /// ================= get cart API =================
  Future<void> getAllCartData() async {
    try {
      isLoading.value = true;

      ApiResponse apiResponse = await cartRepo.getCartData();
      debugPrint("===================== Cart Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        // Only set cartModel if data exists
        final data = apiResponse.response!.data;
        if (data != null) {
          cartModel = CartModel.fromJson(data);
        } else {
          cartModel = null; // fallback
        }
      } else {
        cartModel = null; // fallback if status != 200
      }
    } catch (e, stackTrace) {
      cartModel = null; // fallback on error
      Get.snackbar('Error', 'Failed to load cart data');
      debugPrint("❌ Error: $e\n$stackTrace");
    } finally {
      // Only stop loading after cartModel is assigned
      isLoading.value = false;
    }
  }



  /// ================= get child for cart API =================
  Future<void> getChildForCartData() async {
    isChildForLoading.value = true;
    try {
      ApiResponse apiResponse = await cartRepo.getChildForCart();
      debugPrint("===================== Cart child get Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        cartChildModel = CartChildsModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load cart child data');
      debugPrint("❌ Error: $e");
    } finally {
      isChildForLoading.value = false;
    }
  }

/// tag a child ============
  Future<bool> tagChildInfo({
    required String lineId,
    required String childId,
  }) async {
    isTagChildLoading.value = true;

    try {
      final data = {
        "line_id": lineId,
        "child_id": childId,
      };

      Get.dialog(
        LoadingDialog(loadText: "Adding.."),
        barrierDismissible: false,
      );

      final apiResponse = await cartRepo.tagChild(data);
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

        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "tag child failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("tag child Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isTagChildLoading.value = false;
    }
  }


  /// cart checkout  ============
  Future<bool> cartCheckoutInfo({
    required String orderId,
    required dynamic totalAmount,
  }) async {
    isCheckoutLoading.value = true;

    try {
      final data = {
        "order_id": orderId,
        "total_amount": totalAmount,
      };

      Get.dialog(
        LoadingDialog(loadText: "Checkout.."),
        barrierDismissible: false,
      );

      final apiResponse = await cartRepo.checkoutCart(data);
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

        invoiceId.value = responseData["data"]["invoice_id"].toString();
        if (kDebugMode) {
          print("invoice id is ===== ${invoiceId.value}");
        }
        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "cart checkout failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("cart checkout Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isCheckoutLoading.value = false;
    }
  }


  /// clear cart  ============
  Future<bool> clearCartInfo() async {
    isClearLoading.value = true;

    try {

      // Get.dialog(
      //   LoadingDialog(loadText: "Clearing cart.."),
      //   barrierDismissible: false,
      // );

      final apiResponse = await cartRepo.clearCart();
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
        cartModel = null;
        //Get.snackbar("Success", "Cart Cleared");
        Get.toNamed(UserBottomNavScreen.routeName);
        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "cart clear failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("cart clear Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isClearLoading.value = false;
    }
  }


  /// confirm payment  ============
  Future<bool> confirmPaymentInfo({
    required String orderId,
    required String invoiceId,
    required String reference,
    required String cardInfo,
    required dynamic totalAmount,
  }) async {
    try {
      final data = {
        "order_id": orderId,
        "total_amount": totalAmount,
        "invoice_id": invoiceId,
        "reference": reference,
        "card_info" : cardInfo,
      };

      final apiResponse = await cartRepo.confirmPayment(data);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;

      if (apiResponse.response!.statusCode == 200) {
        // Close any open dialogs first
        if (Get.isDialogOpen == true) Get.back();

        // Show success message
        Get.snackbar("Success", "Your booking completed");
        await clearCartInfo();

        // Use a small delay to ensure snackbar is visible
        await Future.delayed(const Duration(milliseconds: 1500));

        // Clear ALL routes and go to bottom nav
        Get.offAllNamed(UserBottomNavScreen.routeName);

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "payment confirm failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      debugPrint("payment confirm Error: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }


  /// redeem  ============
  Future<bool> redeemInfo({
    required dynamic orderId,
    required dynamic amount,
  }) async {
    try {
      final data = {
        "order_id": orderId,
        "redeem_amount": amount
      };

      Get.dialog(
        LoadingDialog(loadText: "Redeem..."),
        barrierDismissible: false,
      );

      final apiResponse = await cartRepo.cartRedeem(data);
      if(kDebugMode) {
        print("Order id is ================ $orderId");
        print("Amount is ========== $amount");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (Get.isDialogOpen == true) Get.back();

      if (apiResponse.response!.statusCode == 200) {

        getAllCartData();
        Get.snackbar("Success", "Redeem completed");

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "redeem confirm failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      debugPrint("redeem confirm Error: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }



  /// apply discount code  ============
  Future<bool> applyDiscountCodeInfo({
    required dynamic orderId,
    required dynamic code,
  }) async {
    try {
      final data = {
        "order_id": orderId,
        "code": code
      };

      Get.dialog(
        LoadingDialog(loadText: "Applying Cupon..."),
        barrierDismissible: false,
      );

      final apiResponse = await cartRepo.applyDiscountCode(data);
      if(kDebugMode) {
        print("Order id is ================ $orderId");
        print("Code is ========== $code");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (Get.isDialogOpen == true) Get.back();

      if (apiResponse.response!.statusCode == 200) {

        getAllCartData();
        Get.snackbar("Success", "Discount Approved");

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "discount confirm failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      debugPrint("discount confirm Error: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }


  /// delete single cart  ============
  Future<bool> removeSingleCart({
    required String lineId,
    required BuildContext context,
  }) async {
    try {

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      // 🔒 Close any existing snackbar
      if (Get.isSnackbarOpen) {
        Get.closeAllSnackbars();
      }

      final data = {
        "line_id": lineId,
      };

      Get.dialog(
        LoadingDialog(loadText: "Removing..."),
        barrierDismissible: false,
      );

      final apiResponse = await cartRepo.cartRemoveInfo(data);

      Navigator.of(context).pop();
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (Get.isDialogOpen == true) Get.back();

      if (apiResponse.response!.statusCode == 200) {

        getAllCartData();
        Get.snackbar("Success", "Removed completed");

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "removing confirm failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      debugPrint("removing confirm Error: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }


  /// ================= TOKEN HANDLER =================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 403) {
      Get.offAllNamed(LoginScreen.routeName);
    }
  }

}