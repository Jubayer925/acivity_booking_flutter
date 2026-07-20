import 'package:dio/dio.dart';
import 'package:fahader1/features/checkout/controller/check_out_controller.dart';
import 'package:fahader1/features/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

Future<void> createTapCharge(BuildContext context, dynamic amount, dynamic orderId, dynamic invoiceId, CheckOutController controller) async {
  final dio = Dio();
  final ProfileController profileController = Get.find<ProfileController>();

  // Get phone number from profile
  String phoneString = profileController.profileModel?.phone?.toString() ?? "+966505849314";
  debugPrint("📱 Original phone string: $phoneString");

  // Helper function to format phone for Tap
  Map<String, dynamic> formatPhoneForTap(String phone) {
    try {
      // Remove all non-digit characters
      String digitsOnly = phone.replaceAll(RegExp(r'[^0-9]'), '');
      debugPrint("📱 Digits only: $digitsOnly");

      // Handle empty or invalid phone
      if (digitsOnly.isEmpty || digitsOnly.length < 8) {
        debugPrint("⚠️ Using default phone number");
        return {
          "country_code": 966,
          "number": 505849314,
        };
      }

      // For Saudi numbers (starting with 966)
      if (digitsOnly.startsWith('966') && digitsOnly.length >= 12) {
        String countryCode = digitsOnly.substring(0, 3);
        String number = digitsOnly.substring(3);

        // Ensure number is not too long
        if (number.length > 9) {
          number = number.substring(0, 9);
        }

        debugPrint("📱 Country code: $countryCode, Number: $number");

        return {
          "country_code": int.tryParse(countryCode) ?? 966,
          "number": int.tryParse(number) ?? 505849314,
        };
      }
      // For other formats, assume it's already a local number
      else {
        // Ensure number is not too long
        if (digitsOnly.length > 9) {
          digitsOnly = digitsOnly.substring(0, 9);
        }

        return {
          "country_code": 966,
          "number": int.tryParse(digitsOnly) ?? 505849314,
        };
      }
    } catch (e) {
      debugPrint("❌ Error formatting phone: $e");
      return {
        "country_code": 966,
        "number": 505849314,
      };
    }
  }

  try {
    // Format phone
    final formattedPhone = formatPhoneForTap(phoneString);
    debugPrint("📱 Formatted phone for Tap: $formattedPhone");

    // Convert amount to DOUBLE (not halalas)
    // Tap API expects amount in the major currency unit (SAR), not halalas
    final double amountDouble = double.tryParse(amount.toString()) ?? 0.0;
    debugPrint("💰 Amount: $amountDouble SAR");

    // IMPORTANT: Tap API expects amount as a number (not string)
    // For 519.89 SAR, send 519.89 (not 51989)

    // Prepare customer data
    final customerName = profileController.profileModel?.name?.toString() ?? "Customer";
    final customerEmail = profileController.profileModel?.email?.toString() ?? "customer@example.com";

    debugPrint("👤 Customer: $customerName, $customerEmail");

    // Prepare request data - amount is in SAR, not halalas
    final requestData = {
      "amount": amountDouble, // Send as SAR (519.89), not halalas
      "currency": "SAR",
      "customer_initiated": true,
      "threeDSecure": true,
      "save_card": false,
      "description": "Payment for Order #$orderId",
      "metadata": {
        "order_id": orderId.toString(),
        "invoice_id": invoiceId.toString(),
        "customer_id": profileController.profileModel?.id?.toString() ?? ""
      },
      "receipt": {
        "email": true,
        "sms": false
      },
      "reference": {
        "transaction": "txn_${DateTime.now().millisecondsSinceEpoch}",
        "order": "ord_$orderId"
      },
      "customer": {
        "first_name": customerName.split(' ').first,
        "last_name": customerName.split(' ').length > 1 ? customerName.split(' ').last : "",
        "email": customerEmail,
        "phone": formattedPhone,
      },
      "merchant": {
        "id": "1234" // TODO: Replace with your actual merchant ID
      },
      "source": {
        "id": "src_all"
      },
      "post": {
        "url": "https://your-backend.com/tap-webhook" // TODO: Update with your webhook
      },
      "redirect": {
        "url": "https://your-backend.com/tap-redirect?order_id=$orderId&invoice_id=$invoiceId" // TODO: Update with your redirect
      }
    };

    // Debug request data
    debugPrint("📤 Request to Tap API:");
    debugPrint(requestData.toString());

    // Add interceptor to log request/response details
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint("🚀 Sending request to: ${options.uri}");
        debugPrint("📝 Request headers: ${options.headers}");
        debugPrint("📝 Request data: ${options.data}");
        return handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint("✅ Response received: ${response.statusCode}");
        debugPrint("📝 Response data: ${response.data}");
        return handler.next(response);
      },
      onError: (DioException error, handler) {
        debugPrint("❌ Dio Error: ${error.message}");
        debugPrint("❌ Error type: ${error.type}");
        debugPrint("❌ Error response: ${error.response?.data}");
        return handler.next(error);
      },
    ));

    // 1️⃣ Create the Tap charge
    final response = await dio.post(
      'https://api.tap.company/v2/charges/',
      options: Options(
        headers: {
          'Authorization': 'Bearer sk_test_XKokBfNWv6FIYuTMg5sLPjhJ',
          'accept': 'application/json',
          'content-type': 'application/json',
          'lang_code': 'en',
        },
        validateStatus: (status) {
          return status! < 500;
        },
      ),
      data: requestData,
    );

    debugPrint("📥 Tap API Response Status: ${response.statusCode}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final paymentUrl = response.data['transaction']['url'];
      debugPrint("🔗 Payment URL: $paymentUrl");

      // 2️⃣ Open WebView for payment
      await Get.to(
        Scaffold(
          appBar: AppBar(
            title: const Text("Tap Payment"),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(),
            ),
          ),
          body: WebViewWidget(
            controller: WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..setNavigationDelegate(
                NavigationDelegate(
                  onPageStarted: (String url) async {
                    debugPrint("🌐 Page Started: $url");

                    // 3️⃣ Detect redirect - Match the redirect URL you set above
                    if (url.contains("your-backend.com/tap-redirect") ||
                        url.contains("example.com/redirect") ||
                        url.contains("tap.company")) {
                      debugPrint("🔄 Redirect detected: $url");

                      final uri = Uri.parse(url);

                      // Try to get charge ID from various possible parameters
                      final chargeId = uri.queryParameters['tap_id'] ??
                          uri.queryParameters['charge_id'] ??
                          uri.queryParameters['id'] ??
                          uri.queryParameters['chg_code'];

                      // Also check for charge ID in fragment
                      if (chargeId == null && uri.fragment.isNotEmpty) {
                        final fragmentParams = Uri.splitQueryString(uri.fragment);
                        final fragmentChargeId = fragmentParams['tap_id'] ??
                            fragmentParams['charge_id'];
                        if (fragmentChargeId != null) {
                          debugPrint("Reference from fragment: $fragmentChargeId");
                          Get.back();
                          await handleTapRedirect(
                              fragmentChargeId,
                              controller,
                              orderId,
                              invoiceId,
                              amountDouble
                          );
                          return;
                        }
                      }

                      if (chargeId != null) {
                        debugPrint("✅ Charge ID found: $chargeId");

                        // Close webview first
                        Get.back();

                        // Handle redirect after webview is closed
                        await handleTapRedirect(
                            chargeId,
                            controller,
                            orderId,
                            invoiceId,
                            amountDouble
                        );
                      } else {
                        debugPrint("⚠️ No charge ID found in URL");
                        Get.snackbar(
                          "Info",
                          "Payment completed. Please check your order status.",
                          backgroundColor: Colors.blue,
                          colorText: Colors.white,
                        );
                        Get.back();
                      }
                    }
                  },
                  onWebResourceError: (WebResourceError error) {
                    debugPrint("❌ WebView Error: ${error.description}");
                  },
                  onNavigationRequest: (NavigationRequest request) {
                    debugPrint("🌐 Navigation to: ${request.url}");
                    return NavigationDecision.navigate;
                  },
                ),
              )
              ..loadRequest(Uri.parse(paymentUrl)),
          ),
        ),
      );
    } else {
      debugPrint("❌ Tap API Error Response: ${response.data}");
      Get.snackbar(
        "Payment Error",
        "Failed to create payment. Status: ${response.statusCode}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  } catch (e) {
    debugPrint("❌ Tap Error Details: $e");
    debugPrint("❌ Error type: ${e.runtimeType}");

    if (e is DioException) {
      debugPrint("❌ Dio Error Response: ${e.response?.data}");
      debugPrint("❌ Dio Error Status: ${e.response?.statusCode}");

      // Show more specific error message
      String errorMessage = "Failed to process payment.";
      if (e.response?.data != null) {
        final errorData = e.response!.data;
        if (errorData is Map && errorData.containsKey('errors')) {
          errorMessage = errorData['errors'].toString();
        } else if (errorData is Map && errorData.containsKey('description')) {
          errorMessage = errorData['description'].toString();
        }
      }

      Get.snackbar(
        "Payment Error",
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        "Error",
        "Failed to process payment. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}



Future<void> handleTapRedirect(
    String chargeId,
    CheckOutController controller,
    dynamic orderID,
    dynamic invoiceId,
    dynamic total,
    ) async {
  final dio = Dio();

  debugPrint("🔄 Verifying charge: $chargeId");

  try {
    final response = await dio.get(
      'https://api.tap.company/v2/charges/$chargeId',
      options: Options(
        headers: {
          'Authorization': 'Bearer sk_test_XKokBfNWv6FIYuTMg5sLPjhJ',
          'accept': 'application/json',
        },
        validateStatus: (status) {
          return status! < 500;
        },
      ),
    );

    debugPrint("📥 Charge verification response: ${response.statusCode}");
    debugPrint("📥 Full Response data: ${response.data}");

    if (response.statusCode == 200) {
      final data = response.data;
      String cardInfo = ""; // Declare here, not inside if blocks

      // ================== PAYMENT METHOD DEBUG (SAFE) ==================
      if (data.containsKey('source')) {
        final source = data['source'];

        final sourceType = source['type']; // CREDIT / DEBIT / WALLET
        final paymentMethod = source['payment_method']; // VISA / MASTERCARD / GOOGLE_PAY / APPLE_PAY
        final brand = source['brand']; // VISA / MASTERCARD (sometimes)
        final last4 = source['card']?['last_four'];

        debugPrint("💳 SOURCE TYPE: $sourceType");
        debugPrint("💳 PAYMENT METHOD: $paymentMethod");
        debugPrint("💳 BRAND: $brand");
        debugPrint("💳 LAST 4 DIGITS: $last4");

        // Build card info string
        cardInfo = "$paymentMethod";
        if (last4 != null && last4 is String) {
          cardInfo += " ****$last4";
        }

      } else {
        debugPrint("⚠️ Tap response does NOT contain 'source' — card type unavailable");
      }
      // ================================================================

      final status = data['status'];
      final amount = data['amount'];
      final currency = data['currency'];

      debugPrint("💰 Charge amount: $amount $currency");
      debugPrint("=================== Payment status: $status");

      if (status == 'CAPTURED') {
        Get.snackbar(
          "Payment Successful!",
          "SAR ${total.toStringAsFixed(2)} has been paid successfully.",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );

        // Confirm payment with backend
        final success = await controller.confirmPaymentInfo(
            orderId: orderID.toString(),
            invoiceId: invoiceId.toString(),
            reference: chargeId.toString(),
            totalAmount: total.toString(),
            cardInfo: cardInfo // Now this has the actual value
        );

        if (success) {
          debugPrint("✅ Payment confirmed with backend");
          debugPrint("💳 Card info sent: $cardInfo");
        }
      } else if (status == 'PENDING') {
        Get.snackbar(
          "Payment Pending",
          "Your payment is being processed. Please check back later.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } else if (status == 'CANCELLED') {
        Get.snackbar(
          "Payment Cancelled",
          "Your payment was cancelled.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Payment Failed",
          "Status: $status",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } else {
      Get.snackbar(
        "Verification Failed",
        "Unable to verify payment status. Please contact support.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  } catch (e) {
    debugPrint("❌ Charge verification error: $e");
    Get.snackbar(
      "Error",
      "Failed to verify payment. Please contact support.",
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}