import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/modules/home/controllers/home_controller.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import 'home_header.dart';
import 'trip_card.dart';

class HomeTabSection extends StatelessWidget {
  const HomeTabSection({
    super.key,
    required this.controller,
  });

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    final trips = controller.trips;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HomeHeader(title: 'Home', showSearch: true),
        const SizedBox(height: 16),
        if (controller.isLoadingTrips)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (trips.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(
              child: Text('لا توجد رحلات متاحة حالياً'),
            ),
          )
        else ...[
          if (controller.tripsError != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'تعذر تحديث البيانات من الخادم، تم عرض البيانات المتاحة حالياً.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ...trips.map(
            (trip) => TripCard(
              trip: trip,
              onTap: () => Get.toNamed(
                Routes.HOTEL_DETAILS,
                arguments: trip,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
