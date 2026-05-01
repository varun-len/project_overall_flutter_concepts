import 'package:all_concepts_practice/framework/repository/Trip/model/tripModel.dart';
import 'package:all_concepts_practice/ui/routing/navigation_stack_item.dart';
import 'package:all_concepts_practice/ui/routing/stack.dart';
import 'package:all_concepts_practice/ui/util/theme/text_style.dart';
import 'package:all_concepts_practice/ui/util/widgets/common_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class TripCard extends ConsumerWidget {
  final TripData trip;

  const TripCard({Key? key, required this.trip}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          ref.read(navigationStackController).push(NavigationStackItem.tripDetail(trip: trip));
        },
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.grey.shade50],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CommonText(
                      title: trip.name ?? 'no_name'.tr(),
                      style: TextStyles.bold.copyWith(fontSize: 18, color: Colors.blue.shade900),
                    ),
                  ),
                  _buildStatusChip(trip.tripStatus ?? ''),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.location_on, size: 18, color: Colors.red.shade400),
                  const SizedBox(width: 6),
                  Expanded(
                    child: CommonText(
                      title: trip.mall?.name ?? 'no_mall'.tr(),
                      fontWeight: TextStyles.fwMedium,
                      clrFont: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    _buildTimeRow(Icons.calendar_today, 'starts'.tr(), trip.scheduledStartDate),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Divider(height: 1, thickness: 0.5),
                    ),
                    _buildTimeRow(Icons.event_available, 'ends'.tr(), trip.scheduledEndDate),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeRow(IconData icon, String label, int? timestamp) {
    String dateStr = 'N/A';
    if (timestamp != null) {
      dateStr = DateFormat('dd MMM yyyy, hh:mm a')
          .format(DateTime.fromMillisecondsSinceEpoch(timestamp));
    }

    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.blue.shade700),
        const SizedBox(width: 8),
        CommonText(
          title: '$label: ',
          fontSize: 12,
          clrFont: Colors.grey.shade700,
        ),
        Expanded(
          child: CommonText(
            title: dateStr,
            fontSize: 12,
            fontWeight: TextStyles.fwSemiBold,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String statusLabel = status;
    
    switch (status.toUpperCase()) {
      case 'SCHEDULED':
        color = Colors.blue;
        statusLabel = 'scheduled'.tr();
        break;
      case 'ONGOING':
        color = Colors.orange;
        statusLabel = 'ongoing'.tr();
        break;
      case 'COMPLETED':
        color = Colors.green;
        statusLabel = 'completed'.tr();
        break;
      case 'CANCELLED':
        color = Colors.red;
        statusLabel = 'cancelled'.tr();
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: CommonText(
        title: statusLabel,
        fontSize: 11,
        clrFont: color,
        fontWeight: TextStyles.fwBold,
      ),
    );
  }
}
