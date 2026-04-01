import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  bool pushNotificationsEnabled = false;
  String profileName = 'Yennefer Doe';
  String phoneNumber = '0945623462';

  TextEditingController? nameTextController;
  TextEditingController? phoneTextController;

  @override
  void onInit() {
    super.onInit();
    nameTextController = TextEditingController(text: profileName);
    phoneTextController = TextEditingController(text: phoneNumber);
  }

  @override
  void onClose() {
    nameTextController?.dispose();
    phoneTextController?.dispose();
    super.onClose();
  }

  void togglePushNotifications(bool value) {
    pushNotificationsEnabled = value;
    update();
  }

  void syncProfileEditors() {
    nameTextController?.text = profileName;
    phoneTextController?.text = phoneNumber;
    update();
  }

  void updateProfile() {
    final String nextName = nameTextController?.text.trim() ?? '';
    final String nextPhone = phoneTextController?.text.trim() ?? '';

    if (nextName.isNotEmpty) {
      profileName = nextName;
    }
    if (nextPhone.isNotEmpty) {
      phoneNumber = nextPhone;
    }
    update();
  }
}
