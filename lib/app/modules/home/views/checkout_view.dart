import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/core/services/app_notifier.dart';
import 'package:travel_mate_app/app/core/services/auth_session.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/data/model/booking/checkout_args.dart';
import 'package:travel_mate_app/app/data/model/booking/passenger_model.dart';
import 'package:travel_mate_app/app/data/demo/demo_data.dart';
import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';
import 'package:travel_mate_app/app/services/booking/bookings_services.dart';

import '../widgets/payment_method_tile.dart';
import '../widgets/summary_row.dart';
import '../widgets/travel_widgets.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final BookingsServices _bookingsServices = BookingsServices();
  String paymentMethod = 'online';
  int cardIndex = 0;
  bool showSuccessOverlay = false;
  bool isSubmitting = false;

  List<PassengerModel> _buildPassengers({
    required int count,
    required String? contactName,
  }) {
    final String leadName =
        (contactName != null && contactName.trim().isNotEmpty)
            ? contactName.trim()
            : 'Traveler 1';

    return List<PassengerModel>.generate(count, (index) {
      return PassengerModel(
        full_name: index == 0 ? leadName : 'Traveler ${index + 1}',
        passport_number: 'TEMP-${index + 1}',
        age: 30,
      );
    });
  }

  Future<void> _submitBooking({
    required TripModel trip,
    required int passengerCount,
    required String? contactName,
  }) async {
    if (!AuthSession.isLoggedIn) {
      AppNotifier.showMessage(
        'تسجيل الدخول مطلوب',
        'يجب تسجيل الدخول قبل إتمام الحجز.',
      );
      Get.toNamed(Routes.LOGIN);
      return;
    }

    setState(() => isSubmitting = true);

    try {
      await _bookingsServices.createGroupBooking(
        tripId: trip.id,
        passengers: _buildPassengers(
          count: passengerCount,
          contactName: contactName,
        ),
      );

      if (!mounted) return;
      setState(() => showSuccessOverlay = true);
    } catch (error) {
      AppNotifier.showError(
        error is AppError ? error : AppError(message: error.toString()),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dynamic args = Get.arguments;
    final CheckoutArgs checkoutArgs = args is CheckoutArgs
        ? args
        : CheckoutArgs(
            trip: (args as TripModel?) ?? DemoData.trips.first,
            passengerCount: 4,
          );
    final TripModel trip = checkoutArgs.trip;
    final int passengerCount = checkoutArgs.passengerCount;
    final NumberFormat currency = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F1F0),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: Get.back,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.text,
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Checkout',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const TravelHeroBanner(compact: true, title: 'Checkout'),
                  const SizedBox(height: 14),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckoutInfoCard(
                            title: 'Payment Method',
                            child: Column(
                              children: [
                                PaymentMethodTile(
                                  title: 'Cash',
                                  subtitle: 'Pay at the meeting point',
                                  icon: Icons.payments_outlined,
                                  selected: paymentMethod == 'cash',
                                  onTap: () =>
                                      setState(() => paymentMethod = 'cash'),
                                ),
                                const SizedBox(height: 10),
                                PaymentMethodTile(
                                  title: 'Online',
                                  subtitle: 'Use your bank card',
                                  icon: Icons.account_balance_wallet_outlined,
                                  selected: paymentMethod == 'online',
                                  onTap: () =>
                                      setState(() => paymentMethod = 'online'),
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  children: List.generate(3, (index) {
                                    final cards = [
                                      ('VISA', const Color(0xFF1B2E78)),
                                      ('mastercard', const Color(0xFFD7692D)),
                                      ('', AppColors.text),
                                    ];
                                    final bool selected = cardIndex == index;
                                    return Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: index == 2 ? 0 : 10,
                                        ),
                                        child: InkWell(
                                          onTap: () => setState(
                                            () => cardIndex = index,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          child: Container(
                                            height: 54,
                                            decoration: BoxDecoration(
                                              color: selected
                                                  ? const Color(0xFFFFF1EC)
                                                  : const Color(0xFFF1F1F1),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                color: selected
                                                    ? AppColors.primary
                                                    : Colors.transparent,
                                              ),
                                            ),
                                            child: Center(
                                              child: index == 2
                                                  ? const Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        CircleAvatar(
                                                          radius: 9,
                                                          backgroundColor:
                                                              Color(0xFFE44C39),
                                                        ),
                                                        SizedBox(width: 4),
                                                        CircleAvatar(
                                                          radius: 9,
                                                          backgroundColor:
                                                              Color(0xFFF5B400),
                                                        ),
                                                      ],
                                                    )
                                                  : Text(
                                                      cards[index].$1,
                                                      style: TextStyle(
                                                        fontSize: index == 1
                                                            ? 12
                                                            : 16,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        color: cards[index].$2,
                                                      ),
                                                    ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          CheckoutInfoCard(
                            title: 'Summary',
                            child: Column(
                              children: [
                                SummaryRow(
                                  label: 'Passengers',
                                  value: '$passengerCount',
                                  leadingIcon: Icons.escalator_warning_rounded,
                                ),
                                const SizedBox(height: 12),
                                SummaryRow(
                                  label: 'Price',
                                  value:
                                      currency.format((trip.price * passengerCount).toInt()),
                                  leadingIcon: Icons.receipt_long_rounded,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: isSubmitting
                        ? null
                        : () => _submitBooking(
                              trip: trip,
                              passengerCount: passengerCount,
                              contactName: checkoutArgs.contactName,
                            ),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Continue Payment'),
                  ),
                ],
              ),
            ),
            if (showSuccessOverlay) ...[
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.22),
                ),
              ),
              Center(
                child: PaymentSuccessDialog(
                  onHomeTap: () {
                    setState(() => showSuccessOverlay = false);
                    Get.offAllNamed('/home');
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
