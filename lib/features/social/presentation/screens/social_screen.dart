import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SocialScreen extends ConsumerStatefulWidget {
  const SocialScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends ConsumerState<SocialScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _friends = [
    {
      'id': '1',
      'name': 'Sarah Chen',
      'location': 'San Jose, CA',
      'utpr': 4.2,
      'dupr': 4.35,
      'status': 'online',
      'avatar': 'SC',
    },
    {
      'id': '2',
      'name': 'Mike Rodriguez',
      'location': 'Austin, TX',
      'utpr': 3.8,
      'dupr': 3.92,
      'status': 'offline',
      'avatar': 'MR',
    },
  ];

  final List<Map<String, dynamic>> _groups = [
    {
      'id': '1',
      'name': 'SF Bay Area Pickleballers',
      'members': 156,
      'description': 'Active pickleball community in the Bay Area',
      'isJoined': true,
    },
    {
      'id': '2',
      'name': 'Competitive Players Network',
      'members': 89,
      'description': 'For players rated 4.0 and above',
      'isJoined': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Social'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Friends (${_friends.length})'),
            Tab(text: 'Groups (${_groups.where((g) => g['isJoined']).length})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildFriendsTab(), _buildGroupsTab()],
      ),
    );
  }

  Widget _buildFriendsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _friends.length,
      itemBuilder: (context, index) {
        final friend = _friends[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.primary,
                      child: Text(friend['avatar'], style: AppTextStyles.labelLarge.copyWith(color: AppColors.onPrimary)),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: friend['status'] == 'online' ? AppColors.online : AppColors.offline,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.surface, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(friend['name'], style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      Text(friend['location'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text('UTPR: ${friend['utpr']}', style: AppTextStyles.labelSmall.copyWith(color: AppColors.primary)),
                          const SizedBox(width: 12),
                          Text('DUPR: ${friend['dupr']}', style: AppTextStyles.labelSmall.copyWith(color: AppColors.secondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.sports_tennis),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer.withOpacity(0.3),
                    foregroundColor: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGroupsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _groups.length,
      itemBuilder: (context, index) {
        final group = _groups[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryContainer.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.group, color: AppColors.secondary, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(group['name'], style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
                          Text('${group['members']} members', style: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    if (group['isJoined'])
                      OutlinedButton(onPressed: () {}, child: const Text('Joined'))
                    else
                      ElevatedButton(onPressed: () {}, child: const Text('Join')),
                  ],
                ),
                const SizedBox(height: 12),
                Text(group['description'], style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        );
      },
    );
  }
}