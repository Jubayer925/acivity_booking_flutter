

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

Future<void> tapCharge(BuildContext context) async {
  final dio = Dio();

  try {
    final response = await dio.post(
      'https://api.tap.company/v2/charges/',
      options: Options(
        headers: {
          'Authorization': 'Bearer sk_test_XKokBfNWv6FIYuTMg5sLPjhJ',
          'accept': 'application/json',
          'content-type': 'application/json',
          'lang_code': 'en',
        },
      ),
      data: {
        "amount": 1000,
        "currency": "SAR",
        "customer_initiated": true,
        "threeDSecure": true,
        "save_card": false,
        "description": "Test Payment SAR",
        "metadata": {"udf1": "Metadata 1"},
        "receipt": {"email": false, "sms": false},
        "reference": {"transaction": "txn_01", "order": "ord_01"},
        "customer": {
          "first_name": "Test",
          "middle_name": "User",
          "last_name": "Demo",
          "email": "test@test.com",
          "phone": {"country_code": 966, "number": 512345678}
        },
        "merchant": {"id": "1234"},
        "source": {"id": "src_card"},
        "post": {"url": "https://example.com/post"},
        "redirect": {"url": "https://example.com/redirect"}
      },
    );

    debugPrint("✅ Tap Response: ${response.data}");

    final String paymentUrl = response.data['transaction']['url'];
    debugPrint("🔗 Payment URL: $paymentUrl");

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text("Tap Payment")),
          body: WebViewWidget(
            controller: WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..setNavigationDelegate(
                NavigationDelegate(
                  onPageStarted: (String url) {
                    debugPrint("🌐 Page Started: $url");

                    if (url.startsWith("https://example.com/redirect")) {
                      final uri = Uri.parse(url);

                      final String? chargeId =
                          uri.queryParameters['tap_id'] ??
                              uri.queryParameters['charge_id'] ??
                              uri.queryParameters['id'];

                      debugPrint("✅ Tap Charge Reference: $chargeId");

                      /// 👉 Send this chargeId to backend
                      // sendChargeIdToBackend(chargeId);

                      Navigator.of(context).pop();
                    }
                  },
                ),
              )
              ..loadRequest(Uri.parse(paymentUrl)),
          ),
        ),
      ),
    );
  } catch (e) {
    debugPrint("❌ Tap Error: $e");
  }
}

