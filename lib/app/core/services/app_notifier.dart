// ignore_for_file: public_member_api_docs
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'error_handler.dart';

class AppNotifier {
  /// Show an error message using GetX snackbar.
  /// Accepts an [AppError] returned from [ErrorHandler.parse].
  static void showError(AppError error) {
    Get.snackbar(
      'خطأ',
      error.message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade700,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 4),
    );
  }

  /// Show a success/info message using GetX snackbar.
  static void showMessage(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 3),
    );
  }
}
