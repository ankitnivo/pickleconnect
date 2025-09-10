import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CourtDetailScreen extends StatelessWidget {
  final String courtId;

  const CourtDetailScreen({
    Key? key,
    required this.courtId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Court Details'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageGallery(),
            _buildCourtInfo(),
            _buildAmenities(),
            _buildLocation(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBookingBar(context),
    );
  }

  Widget _buildImageGallery() {
    return Container(
      height: 250,
      color: AppColors.primaryContainer.withOpacity(0.3),
      child: const Center(
        child: Icon(Icons.sports_tennis, size: 64, color: AppColors.primary),
      ),
    );
  }

  Widget _buildCourtInfo() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pacific Pickleball Club',
                  style: AppTextStyles.headlineSmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star, size: 20, color: AppColors.ratingGold),
                  const SizedBox(width: 4),
                  Text('4.8', style: AppTextStyles.titleMedium),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '123 Sports Avenue, San Jose, CA 95110',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Premium outdoor pickleball facility featuring 6 regulation courts.',
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildAmenities() {
    final amenities = [
      {'name': 'Parking', 'icon': Icons.local_parking},
      {'name': 'Restrooms', 'icon': Icons.wc},
      {'name': 'Pro Shop', 'icon': Icons.store},
      {'name': 'Water Fountain', 'icon': Icons.water_drop},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Amenities', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: amenities.length,
            itemBuilder: (context, index) {
              final amenity = amenities[index];
              return Column(
                children: [
                  Icon(amenity['icon'] as IconData, color: AppColors.primary),
                  const SizedBox(height: 8),
                  Text(amenity['name'] as String, style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLocation() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Location', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 48, color: AppColors.primary),
                  SizedBox(height: 8),
                  Text('Interactive Map', style: AppTextStyles.titleMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Starting from', style: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
              Text('\$25/hour', style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Book Court'),
            ),
          ),
        ],
      ),
    );
  }
}