import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Travel Mate",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: TravelMateTheme.lightTheme,
    ),
  );
}
