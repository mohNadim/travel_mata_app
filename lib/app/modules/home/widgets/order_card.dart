import 'package:flutter/material.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/data/model/order/order_preview.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onPrimaryTap,
    this.onSecondaryTap,
  });

  final OrderPreview order;
  final VoidCallback onPrimaryTap;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    final bool isPending = order.status == OrderState.pending;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: isPending
                      ? const Color(0xFFFFEFE9)
                      : const Color(0xFFDDFBE4),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isPending ? 'Pending' : 'Ready',
                  style: TextStyle(
                    color:
                        isPending ? AppColors.primary : const Color(0xFF2E9C53),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                order.hotelTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Spacer(),
              Text(
                order.destination,
                style: const TextStyle(
                  color: AppColors.lightText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (isPending) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: onSecondaryTap,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(38),
                      side: const BorderSide(color: AppColors.primary),
                      foregroundColor: AppColors.text,
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text('Cancel Order'),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: onPrimaryTap,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(38),
                    padding: EdgeInsets.zero,
                  ),
                  child: const Text('Trip Detail'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
