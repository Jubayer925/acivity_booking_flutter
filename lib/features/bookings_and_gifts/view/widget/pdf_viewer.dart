import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

class PdfDownloader {
  static Future<void> downloadAndOpenPdf({
    required BuildContext context,
    required String url,
    String? fileName,
    VoidCallback? onSuccess,
    VoidCallback? onError,
  }) async {
    try {
      // Show loading indicator
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      scaffoldMessenger.showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              CircularProgressIndicator.adaptive(),
              SizedBox(width: 12),
              Text('Downloading PDF...'),
            ],
          ),
          duration: Duration(seconds: 30),
        ),
      );

      final dir = await getTemporaryDirectory();

      // Ensure unique file name per URL
      final fileNameFromUrl = url.split('/').last.split('?').first; // remove query params
      final uniqueFileName = fileName ?? fileNameFromUrl;
      final filePath = '${dir.path}/$uniqueFileName';
      final file = File(filePath);

      // Always download fresh PDF to avoid old cache
      final response = await Dio().get(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 30),
        ),
      );
      await file.writeAsBytes(response.data);

      // Close snackbar
      scaffoldMessenger.hideCurrentSnackBar();

      // Open file
      final result = await OpenFile.open(filePath);

      if (result.type != ResultType.done) {
        _showErrorSnackBar(context, 'Could not open PDF file');
        onError?.call();
      } else {
        onSuccess?.call();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      _showErrorSnackBar(context, 'Failed to download PDF: ${e.toString()}');
      onError?.call();
    }
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
