import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CourtsScreen extends ConsumerStatefulWidget {
  const CourtsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CourtsScreen> createState() => _CourtsScreenState();
}

class _CourtsScreenState extends ConsumerState<CourtsScreen> {
  bool _showMap = true;
  String _selectedFilter = 'All';
  
  final List<Map<String, dynamic>> _courts = [
    {
      'id': '1',
      'name': 'Pacific Pickleball Club',
      'address': '123 Sports Ave, San Jose, CA',
      'distance': '2.3 km',
      'rating': 4.8,
      'price': '\$25/hour',
      'surface': 'Hard Court',
      'indoor': false,
      'courts': 6,
      'amenities': ['Parking', 'Restrooms', 'Pro Shop'],
    },
    {
      'id': '2',
      'name': 'Austin Indoor Sports',
      'address': '456 Paddle Rd, Austin, TX',
      'distance': '3.7 km',
      'rating': 4.6,
      'price': '\$35/hour',
      'surface': 'Composite',
      'indoor': true,
      'courts': 8,
      'amenities': ['Climate Control', 'Locker Rooms', 'Cafe'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Courts'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _showMap = !_showMap;
              });
            },
            icon: Icon(_showMap ? Icons.list : Icons.map),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: _showMap ? _buildMapView() : _buildListView(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add_location),
        label: const Text('Book Court'),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search courts by name or location...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: AppColors.surfaceVariant.withOpacity(0.3),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Indoor', 'Outdoor', 'Nearby', 'Available'];
    
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = selected ? filter : 'All';
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildMapView() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.primaryContainer.withOpacity(0.1),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map_outlined, size: 64, color: AppColors.primary),
            SizedBox(height: 16),
            Text('Interactive Map View', style: AppTextStyles.titleMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _courts.length,
      itemBuilder: (context, index) {
        final court = _courts[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.surface,
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        court['name'],
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, size: 16, color: AppColors.ratingGold),
                        const SizedBox(width: 4),
                        Text(court['rating'].toString()),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  court['address'],
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      court['price'],
                      style: AppTextStyles.titleMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Book Now'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}