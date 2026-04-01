// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';

import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/forgot_password_view.dart';
import '../modules/auth/views/otp_view.dart';
import '../modules/auth/views/reset_password_view.dart';
import '../modules/auth/views/sign_up_view.dart';
import '../modules/auth/views/success_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/checkout_view.dart';
import '../modules/home/views/hotel_details_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/order_details_view.dart';
import '../modules/home/views/terms_conditions_view.dart';
import '../modules/onboarding/views/onboarding_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.ONBOARDING;

  static final routes = [
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.HOTEL_DETAILS,
      page: () => const HotelDetailsView(),
    ),
    GetPage(
      name: _Paths.CHECKOUT,
      page: () => const CheckoutView(),
    ),
    GetPage(
      name: _Paths.ORDER_DETAILS,
      page: () => const OrderDetailsView(),
    ),
    GetPage(
      name: _Paths.TERMS,
      page: () => const TermsConditionsView(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
    ),
    GetPage(
      name: _Paths.FORGOT,
      page: () => const ForgotPasswordView(),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => const OtpView(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
    ),
    GetPage(
      name: _Paths.SUCCESS,
      page: () => const SuccessView(),
    ),
  ];
}
