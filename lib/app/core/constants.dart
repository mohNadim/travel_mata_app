// lib/core/constants.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A237E); // اللون الذي استخدمته في واجهاتك
  static const Color accent = Color(0xFFFFC107);
  static const Color background = Color(0xFFF5F5F5);
}

class ApiConfig {
  static const String baseUrl = "http://10.0.2.2:5000/api"; // للـ Android Emulator
  static const String stripePublishableKey = "your_stripe_pub_key";
}