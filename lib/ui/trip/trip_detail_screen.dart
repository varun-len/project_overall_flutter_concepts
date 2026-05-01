import 'package:all_concepts_practice/framework/repository/Trip/model/tripModel.dart';
import 'package:all_concepts_practice/ui/util/theme/text_style.dart';
import 'package:all_concepts_practice/ui/util/widgets/common_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TripDetailScreen extends StatelessWidget {
  final TripData trip;

  const TripDetailScreen({Key? key, required this.trip}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CommonText(
          title: trip.name ?? 'trip_details'.tr(),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (trip.mall?.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: CachedNetworkImage(
                  imageUrl: trip.mall!.imageUrl!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.grey[200]),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            const SizedBox(height: 20),
            _buildSectionHeader('general_information'.tr()),
            _buildDetailRow('trip_id'.tr(), trip.uuid ?? 'N/A'),
            _buildDetailRow('status'.tr(), _getLocalizedStatus(trip.tripStatus ?? 'N/A')),
            _buildDetailRow('type'.tr(), trip.tripType ?? 'N/A'),
            const SizedBox(height: 20),
            _buildSectionHeader('mall_information'.tr()),
            _buildDetailRow('mall_name'.tr(), trip.mall?.name ?? 'N/A'),
            _buildDetailRow('address'.tr(), trip.mall?.address ?? 'N/A'),
            _buildDetailRow('city'.tr(), trip.mall?.cityName ?? 'N/A'),
            _buildDetailRow('state'.tr(), trip.mall?.stateName ?? 'N/A'),
            const SizedBox(height: 20),
            _buildSectionHeader('schedule'.tr()),
            _buildDetailRow('starts'.tr(), _formatDate(trip.scheduledStartDate)),
            _buildDetailRow('ends'.tr(), _formatDate(trip.scheduledEndDate)),
            const SizedBox(height: 20),
            if (trip.agentTripParticipantDTOs != null && trip.agentTripParticipantDTOs!.isNotEmpty) ...[
              _buildSectionHeader('participants'.tr()),
              ...trip.agentTripParticipantDTOs!.map((p) => _buildParticipantTile(p)).toList(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: CommonText(
        title: title,
        style: TextStyles.bold.copyWith(fontSize: 18, color: Colors.blue[900]),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: CommonText(
              title: '$label:',
              fontWeight: FontWeight.bold,
              clrFont: Colors.grey[700],
            ),
          ),
          Expanded(
            child: CommonText(
              title: value,
              clrFont: Colors.black87,
              maxLines: 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantTile(AgentTripParticipantDTOs participant) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: participant.agentProfileImageUrl != null
              ? NetworkImage(participant.agentProfileImageUrl!)
              : null,
          child: participant.agentProfileImageUrl == null ? const Icon(Icons.person) : null,
        ),
        title: CommonText(
          title: participant.agentProfileName ?? 'unknown_agent'.tr(),
          fontWeight: FontWeight.bold,
        ),
        subtitle: CommonText(
          title: participant.agentProfileEmail ?? 'no_email'.tr(),
          fontSize: 12,
        ),
        trailing: CommonText(
          title: participant.agentProfileContactNumber ?? '',
          fontSize: 12,
        ),
      ),
    );
  }

  String _formatDate(int? timestamp) {
    if (timestamp == null) return 'N/A';
    return DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(timestamp));
  }

  String _getLocalizedStatus(String status) {
    switch (status.toUpperCase()) {
      case 'SCHEDULED':
        return 'scheduled'.tr();
      case 'ONGOING':
        return 'ongoing'.tr();
      case 'COMPLETED':
        return 'completed'.tr();
      case 'CANCELLED':
        return 'cancelled'.tr();
      default:
        return status;
    }
  }
}
